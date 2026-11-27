#!/usr/bin/env python
# -*- coding: UTF-8 -*-

import os
from pathlib import Path

import numpy as np
import pandas as pd
import sciv
from anndata import AnnData
from pandas import DataFrame
from tqdm import tqdm


def run_sciv_trs():
    trait_data_dict: dict = {}

    for _genome_ in ["hg19", "hg38"]:
        for _method_ in ["finemap", "susie"]:
            print(f"— genome: {_genome_}, method: {_method_} —")

            _method_label_: str = "" if _method_ == "finemap" else "_susie"

            # fine mapping result data
            variant_pkl_file = os.path.join(variant_path + _method_label_, f"fine_mapping_result_{_genome_}.pkl")
            trait_data = sciv.fl.read_pkl(variant_pkl_file)

            trait_data_dict.update({f"{_genome_}_{_method_}": trait_data})
        
        del _genome_, _method_

    for gse, label, genome in zip(sample_info["f_gse_id"], sample_info["f_label"], sample_info["f_genome"]):

        _label_path_: str = os.path.join(result_path, label)

        _is_skip_: bool = True

        for _method_ in ["finemap", "susie"]:
            # result data
            trs_filename = f"{label}_trs_sciv_{_method_}_data.h5ad"
            trs_file = os.path.join(_label_path_, trs_filename)

            _is_skip_ = _is_skip_ and os.path.exists(trs_file)

            del _method_

        if _is_skip_:
            continue

        # Read scATAC-seq data
        sc_atac_file = os.path.join(sc_atac_path, gse, "data", label, label + "_sc_atac_snapATAC2.h5ad")
        sc_atac_data = sciv.fl.read_h5ad(sc_atac_file)

        for _method_ in ["finemap", "susie"]:

            # get traits
            variant_data_dict, trait_info = trait_data_dict[f"{genome}_{_method_}"]

            # result data
            trs_filename = f"{label}_trs_sciv_{_method_}_data.h5ad"
            trs_file = os.path.join(_label_path_, trs_filename)

            if os.path.exists(trs_file):
                continue

            print(f"Start processing sample {gse}-{label}-{_method_}")

            # run
            trs = sciv.ml.trs(
                adata=sc_atac_data,
                variants=variant_data_dict,
                trait_info=trait_info,
                model_dir=os.path.join(_label_path_, "poisson_vi"),
                save_path=_label_path_,
                cell_rate=0.005 if label.startswith("GSE149683") else None,
                filename_dict={
                    "sc_atac": f"{label}_sc_atac.h5ad",
                    "da_peaks": f"{label}_da_peaks.h5ad",
                    "atac_overlap": f"{label}_atac_overlap_{_method_}.h5ad",
                    "init_score": f"{label}_init_score_{_method_}.h5ad",
                    "cc_data": f"{label}_cc_data.h5ad",
                    "trs": trs_filename
                },
                is_file_exist_loading=True
            )
            print(trs)
            del trs

# noinspection DuplicatedCode
def add_cell_type_index(info: DataFrame, column: str):
    cell_type_group = info[[column]].groupby([column]).size().reset_index()
    cell_type_group.columns = ["cell_type", "count"]
    for ct, count in zip(cell_type_group["cell_type"], cell_type_group["count"]):
        info.loc[info[column] == ct, "f_cell_type_index"] = range(count)
    info["f_cell_type_index"] = info["f_cell_type_index"].astype(int)


def save_cell_type_group(label_adata: AnnData, label: str, method: str, path: str):
    if not os.path.exists(f"{path}/{label}_cell_type_trs_{method}.h5ad"):
        print(f"Saving cell type group {label}-{method}")
        util.makedirs(path)
        # group by cell type
        label_group = sciv.pp.adata_group(label_adata, groupby="f_cell_type", axis=1)
        label_group.write_h5ad(Path(f"{path}/{label}_cell_type_trs_{method}.h5ad"), compression="gzip")


def process_sc_variant_data(group_count: int = 100):

    trait_info = pd.read_table(trait_info_file)
    trait_info.index = trait_info["f_trait_code"].astype(str)

    for label in identifier_list:

        trs_big_path = f"{database_path}/sc_variant_sciv/table/trs_big/{label}"
        trs_path = f"{database_path}/sc_variant_sciv/table/trs/{label}"
        trs_label_cell_type_path = os.path.join(trs_path, "cell_type")
        trs_label_chunk_path = os.path.join(trs_path, "chunk")
        util.makedirs(trs_big_path)
        util.makedirs(trs_path)
        util.makedirs(trs_label_cell_type_path)
        util.makedirs(trs_label_chunk_path)

        # View result file
        big_sciv_file = os.path.join(trs_big_path, f"{label}_trs_sciv.h5ad")

        if os.path.exists(big_sciv_file) and len(os.listdir(trs_label_cell_type_path)) == 1 and len(os.listdir(trs_label_chunk_path)) == group_count:
            print(f"{label} has been processed and completed")
            continue

        print("Handling sc_variant_data for {}".format(label))
        # process data
        label_adata = sciv.fl.read_h5ad(rf"{database_path}/sc_variant_sciv/result/{label}/{label}_trs_sciv_finemap_data.h5ad")
        label_adata.obs["f_cell_type"] = label_adata.obs["cell_type"]
        label_adata.var = sciv.ul.add_column_info(label_adata.var, trait_info, "f_filter")
        # add `cell_type` index
        add_cell_type_index(label_adata.obs, "f_cell_type")
        label_adata = label_adata[:, label_adata.var[label_adata.var['f_filter'] == 1].index.values]
        label_adata.var = label_adata.var[["f_trait_id", "f_trait_code", "f_source_genome", "f_trait_abbr", "f_trait", "f_variant_count"]]
        label_adata.var.index = label_adata.var["f_trait_id"].astype(str)

        trait_id_list = list(label_adata.var.index)

        trait_id_dict = {}
        for i in range(group_count):
            trait_id_dict.update({i: []})

        for trait_id in trait_id_list:
            trait_id_dict[int(trait_id.split("_")[-1]) % group_count].append(trait_id)

        label_adata_sciv = AnnData(sciv.ul.to_sparse(label_adata.X), obs=label_adata.obs, var=label_adata.var)

        # count
        save_cell_type_group(label_adata_sciv, label, "sciv", trs_label_cell_type_path)

        if not os.path.exists(big_sciv_file):
            sciv.fl.save_h5ad(label_adata_sciv, big_sciv_file)

        print(f"Split the file into {group_count} copies")
        for i in tqdm(range(group_count)):

            # separate
            if not os.path.exists(f"{trs_label_chunk_path}/{label}_{str(i)}_trs_sciv.h5ad"):
                label_i_adata_sciv = label_adata_sciv[:, trait_id_dict[i]]
                label_i_adata_sciv.write_h5ad(Path(f"{trs_label_chunk_path}/{label}_{str(i)}_trs_sciv.h5ad"), compression="gzip")


def process_enriched_sample_trait():
    """
    To determine whether traits or diseases show enrichment capability in single-cell samples, we set it up as follows:
        A single-cell sample (row) and a trait or disease (col) are considered 1 if their integrated TRS results are not all zero.
    We define pairs of traits/diseases and single-cell samples with a value of 1 as valid pairs.
    """

    sample_info.index = sample_info["f_sample_id"].astype(str)

    sample_id_list = list(sample_info["f_sample_id"])

    trait_info = pd.read_table(trait_info_file)
    trait_info = trait_info.loc[trait_info["f_filter"] == 1]
    trait_info.index = trait_info["f_trait_id"].astype(str)

    matrix_sciv = np.zeros((len(identifier_list), trait_info.shape[0]), dtype=int)

    label_adata_sciv_dict: dict = {}

    for label in identifier_list:
        label_adata_sciv = sciv.fl.read_h5ad(rf"{database_path}/sc_variant_sciv/table/trs_big/{label}/{label}_trs_sciv.h5ad")
        label_adata_sciv_dict.update({label: label_adata_sciv})

    for label in tqdm(identifier_list):
        sample_id = list(sample_info[sample_info["f_label"] == label]["f_sample_id"])[0]
        index = sample_id_list.index(sample_id)
        label_adata_sciv = label_adata_sciv_dict[label]
        label_adata_sciv = label_adata_sciv[:, trait_info["f_trait_id"].values]
        # count
        label_sciv_sum = np.array(label_adata_sciv.X.sum(axis=0)).flatten()
        label_sciv_sum[label_sciv_sum != 0] = 1
        matrix_sciv[index, :] = label_sciv_sum.astype(int)

    overlap_sciv_label = AnnData(matrix_sciv, obs=sample_info, var=trait_info)
    util.makedirs(f"{database_path}/sc_variant_sciv/table/trait_variant_overlap")
    sciv.fl.save_h5ad(overlap_sciv_label, f"{database_path}/sc_variant_sciv/table/trait_variant_overlap/trs_overlap_sciv.h5ad")


def form_enriched_sample_file():
    for _method_ in ["sciv"]:
        print(f"Start {_method_}...")
        method_enrich_file = f"{database_path}/sc_variant_sciv/table/trait_variant_overlap/trs_overlap_{_method_}.h5ad"
        method_data = sciv.fl.read_h5ad(method_enrich_file)
        method_content = sciv.pp.adata_map_df(method_data)
        method_content["f_trait_index"] = method_content["f_trait_id"].str.split("_", expand=True)[2]
        method_content = method_content[["f_trait_id", "f_sample_id", 'f_trait_code', 'f_trait_abbr', 'f_trait', 'f_source_name', 'f_label', 'f_tissue_type', 'f_trait_index', 'f_index_y', "value"]]
        method_content_have = method_content[method_content["value"] == 1]
        method_content_have = method_content_have[["f_trait_id", "f_sample_id", 'f_trait_code', 'f_trait_abbr', 'f_trait', 'f_source_name', 'f_tissue_type', 'f_label', 'f_trait_index', 'f_index_y']]
        method_content_have.columns = ["f_trait_id", "f_sample_id", 'f_trait_code', 'f_trait_abbr', 'f_trait', 'f_source_name', 'f_tissue_type', 'f_label', 'f_trait_index', 'f_sample_index']
        method_content_have.to_csv(f"{database_path}/sc_variant_sciv/table/trait_variant_overlap/{_method_}_sample_enrichment.txt", sep="\t", header=False, index=False, lineterminator="\n", encoding="utf-8")


def get_statistics_count():
    columns = ["method", "item", "count"]

    data_dict: list[dict] = []

    for _method_ in ["sciv"]:
        print(f"Start {_method_}...")
        method_enrich_file = f"{database_path}/sc_variant_sciv/table/trait_variant_overlap/trs_overlap_{_method_}.h5ad"
        method_data = sciv.fl.read_h5ad(method_enrich_file)
        method_enrich_count = method_data.X[method_data.X != 0].size
        data_dict.append(
            {
                "method": _method_,
                "item": "sample_enrich",
                "count": method_enrich_count
            }
        )

        cell_count: int = 0
        cell_type_count: int = 0

        for _label_ in tqdm(identifier_list):
            label_method_data = sciv.fl.read_h5ad(f"{database_path}/sc_variant_sciv/table/trs_big/{_label_}/{_label_}_trs_{_method_}.h5ad", is_verbose=False)
            cell_count += label_method_data.X.data.size if isinstance(label_method_data.X, sciv.ul.sparse_data) else label_method_data.X[label_method_data.X != 0].size

            label_cell_type_sum = sciv.pp.adata_group(label_method_data, "f_cell_type", axis=1, method="sum").layers["sum"]
            cell_type_count += label_cell_type_sum.data.size if isinstance(label_cell_type_sum, sciv.ul.sparse_data)\
                else label_cell_type_sum[label_cell_type_sum != 0].size

        data_dict.append(
            {
                "method": _method_,
                "item": "cell_enrich",
                "count": cell_count
            }
        )
        data_dict.append(
            {
                "method": _method_,
                "item": "cell_type_enrich",
                "count": cell_type_count
            }
        )

    print(data_dict)
    enrich_data = pd.DataFrame(data_dict, columns=columns)
    enrich_data.to_csv(f"{database_path}/sc_variant_sciv/table/statistics_count.txt", sep="\t", header=True, index=False, lineterminator="\n", encoding="utf-8")


def enriched_data_chunk(group_count: int = 100):
    for _method_ in ["sciv"]:
        print(f"Start {_method_}...")
        file = f"{database_path}/sc_variant_sciv/table/trait_variant_overlap/{_method_}_sample_enrichment.txt"
        data = pd.read_table(file, header=None)
        data.columns = ["f_trait_id", "f_sample_id", 'f_trait_code', 'f_trait_abbr', 'f_trait', 'f_source_name', 'f_tissue_type', 'f_label', 'f_trait_index', 'f_sample_index']

        sample_path: str = f"{database_path}/sc_variant_sciv/table/trait_variant_overlap/sample/{_method_}"
        trait_path: str = f"{database_path}/sc_variant_sciv/table/trait_variant_overlap/trait/{_method_}"
        util.makedirs(sample_path)
        util.makedirs(trait_path)

        print("Sample path:", sample_path)
        for _label_ in tqdm(identifier_list):
            label_data = data[data["f_label"] == _label_]
            sample_id_ = label_data['f_sample_id'].tolist()[0]
            label_data = label_data[["f_trait_id", 'f_trait_code', 'f_trait_abbr', 'f_trait', 'f_source_name', 'f_trait_index']]
            label_data.to_csv(os.path.join(sample_path, f"{sample_id_}_enrich.txt"), sep="\t", header=False, index=False, lineterminator="\n", encoding="utf-8")

        print("Trait path:", trait_path)
        data["group"] = data["f_trait_index"] % group_count

        for _group_ in tqdm(range(group_count)):
            group_data = data[data["group"] == _group_]
            group_data = group_data[["f_trait_id", "f_sample_id", 'f_tissue_type', 'f_label', 'f_sample_index']]
            group_data.to_csv(os.path.join(trait_path, f"trait_{_group_}_enrich.txt"), sep="\t", header=False, index=False, lineterminator="\n", encoding="utf-8")


def create_enrich_sql(group_count: int = 100):

    util.makedirs("./result")

    with open("./result/create_sample_enrich_sciv.sql", "w", encoding="utf-8", newline="\n") as f:
        for _method_ in ["sciv"]:
            for sample_id in sample_info["f_sample_id"]:
                sql_str = f"DROP TABLE IF EXISTS `scvdb`.`t_sample_enrich_{_method_}_{sample_id}`;\n" + \
                          f"CREATE TABLE `scvdb`.`t_sample_enrich_{_method_}_{sample_id}` (\n" + \
                          f"  `f_trait_id` varchar(32) NOT NULL,\n" + \
                          f"  `f_trait_code` varchar(128) NOT NULL,\n" + \
                          f"  `f_trait_abbr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,\n" + \
                          f"  `f_trait` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,\n" + \
                          f"  `f_source_name` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,\n" + \
                          f"  `f_trait_index` int NOT NULL,\n" + \
                          f"  KEY `t_sample_enrich_{_method_}_{sample_id}_trait_index` (`f_trait_index`) USING BTREE\n" + \
                          f") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;\n" + \
                          f"LOAD DATA LOCAL INFILE \"/root/trait_sample/sample/{_method_}/{sample_id}_enrich.txt\" INTO TABLE `scvdb`.`t_sample_enrich_{_method_}_{sample_id}` fields terminated by '\\t' optionally enclosed by '\"' lines terminated by '\\n';\n\n"

                f.write(sql_str)

    with open("./result/create_trait_enrich_sciv.sql", "w", encoding="utf-8", newline="\n") as f:
        for _method_ in ["sciv"]:
            for i in range(group_count):
                sql_str = f"DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_{_method_}_{i}`;\n" + \
                          f"CREATE TABLE `scvdb`.`t_trait_enrich_{_method_}_{i}` (\n" + \
                          f"  `f_trait_id` varchar(32) NOT NULL,\n" + \
                          f"  `f_sample_id` varchar(32) NOT NULL,\n" + \
                          f"  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,\n" + \
                          f"  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,\n" + \
                          f"  `f_sample_index` int NOT NULL,\n" + \
                          f"  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE\n" + \
                          f") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;\n" + \
                          f"LOAD DATA LOCAL INFILE \"/root/trait_sample/trait/{_method_}/trait_{i}_enrich.txt\" INTO TABLE `scvdb`.`t_trait_enrich_{_method_}_{i}` fields terminated by '\\t' optionally enclosed by '\"' lines terminated by '\\n';\n\n"

                f.write(sql_str)


def process_sc_variant_data_susie():

    trait_info = pd.read_excel(trait_info_file_susie)
    trait_info.index = trait_info["f_trait_code"].astype(str)

    for label in identifier_list:

        trs_big_path = f"{database_path}/sc_variant_sciv/table/trs_big_susie/{label}"
        util.makedirs(trs_big_path)

        # View result file
        big_sciv_file = os.path.join(trs_big_path, f"{label}_trs_sciv.h5ad")

        if os.path.exists(big_sciv_file):
            print(f"{label} has been processed and completed")
            continue

        print("Handling sc_variant_data for {}".format(label))
        # process data
        label_adata = sciv.fl.read_h5ad(rf"{database_path}/sc_variant_sciv/result/{label}/{label}_trs_sciv_susie_data.h5ad")
        label_adata.obs["f_cell_type"] = label_adata.obs["cell_type"]
        label_adata.var = sciv.ul.add_column_info(label_adata.var, trait_info, "f_filter")
        # add `cell_type` index
        add_cell_type_index(label_adata.obs, "f_cell_type")
        label_adata = label_adata[:, label_adata.var[label_adata.var['f_filter'] == 1].index.values]
        label_adata.var = label_adata.var[["f_trait_id", "f_trait_code", "f_source_genome", "f_trait_abbr", "f_trait", "f_variant_count"]]
        label_adata.var.index = label_adata.var["f_trait_id"].astype(str)

        label_adata_sciv = AnnData(sciv.ul.to_sparse(label_adata.X), obs=label_adata.obs, var=label_adata.var)

        if not os.path.exists(big_sciv_file):
            sciv.fl.save_h5ad(label_adata_sciv, big_sciv_file)


def process_enriched_sample_trait_susie():

    sample_info.index = sample_info["f_sample_id"].astype(str)

    sample_id_list = list(sample_info["f_sample_id"])

    trait_info: DataFrame = pd.read_excel(trait_info_file_susie)
    trait_info = trait_info.loc[trait_info["f_filter"] == 1]
    trait_info.index = trait_info["f_trait_id"].astype(str)

    matrix_sciv = np.zeros((len(identifier_list), trait_info.shape[0]), dtype=int)

    label_adata_sciv_dict: dict = {}

    for label in identifier_list:
        label_adata_sciv = sciv.fl.read_h5ad(rf"{database_path}/sc_variant_sciv/table/trs_big_susie/{label}/{label}_trs_sciv.h5ad")
        label_adata_sciv_dict.update({label: label_adata_sciv})

    for label in tqdm(identifier_list):
        sample_id = list(sample_info[sample_info["f_label"] == label]["f_sample_id"])[0]
        index = sample_id_list.index(sample_id)

        label_adata_sciv = label_adata_sciv_dict[label]
        label_adata_sciv = label_adata_sciv[:, trait_info["f_trait_id"].values]

        # count
        label_sciv_sum = sciv.ul.to_dense(np.abs(label_adata_sciv.X), is_array=True).sum(axis=0).flatten()
        label_sciv_sum[label_sciv_sum != 0] = 1

        matrix_sciv[index, :] = label_sciv_sum.astype(int)

    overlap_sciv_label = AnnData(matrix_sciv, obs=sample_info, var=trait_info)
    util.makedirs(f"{database_path}/sc_variant_sciv/table/trait_variant_overlap_susie")
    overlap_sciv_label.write_h5ad(Path(f"{database_path}/sc_variant_sciv/table/trait_variant_overlap_susie/trs_overlap_sciv.h5ad"), compression="gzip")


def form_enriched_sample_file_susie():
    for _method_ in ["sciv"]:
        print(f"Start {_method_}...")
        method_enrich_file = f"{database_path}/sc_variant_sciv/table/trait_variant_overlap_susie/trs_overlap_{_method_}.h5ad"
        method_data = sciv.fl.read_h5ad(method_enrich_file)
        method_content = sciv.pp.adata_map_df(method_data)
        method_content["f_trait_index"] = method_content["f_trait_id"].str.split("_", expand=True)[2]
        method_content = method_content[["f_trait_id", "f_sample_id", 'f_trait_code', 'f_trait_abbr', 'f_trait', 'f_source_name', 'f_label', 'f_tissue_type', 'f_trait_index', 'f_index_y', "value"]]
        method_content_have = method_content[method_content["value"] == 1]
        method_content_have = method_content_have[["f_trait_id", "f_sample_id", 'f_trait_code', 'f_trait_abbr', 'f_trait', 'f_source_name', 'f_tissue_type', 'f_label', 'f_trait_index', 'f_index_y']]
        method_content_have.columns = ["f_trait_id", "f_sample_id", 'f_trait_code', 'f_trait_abbr', 'f_trait', 'f_source_name', 'f_tissue_type', 'f_label', 'f_trait_index', 'f_sample_index']
        method_content_have.to_csv(f"{database_path}/sc_variant_sciv/table/trait_variant_overlap_susie/{_method_}_sample_enrichment.txt", sep="\t", header=True, index=False, lineterminator="\n", encoding="utf-8")


def get_statistics_count_susie():
    columns = ["method", "item", "count"]

    data_dict: list[dict] = []

    for _method_ in ["sciv"]:
        print(f"Start {_method_}...")
        method_enrich_file = f"{database_path}/sc_variant_sciv/table/trait_variant_overlap_susie/trs_overlap_{_method_}.h5ad"
        method_data = sciv.fl.read_h5ad(method_enrich_file)
        method_enrich_count = method_data.X[method_data.X != 0].size
        data_dict.append(
            {
                "method": _method_,
                "item": "sample_enrich",
                "count": method_enrich_count
            }
        )

        cell_count: int = 0
        cell_type_count: int = 0

        for _label_ in tqdm(identifier_list):
            label_method_data = sciv.fl.read_h5ad(f"{database_path}/sc_variant_sciv/table/trs_big_susie/{_label_}/{_label_}_trs_{_method_}.h5ad", is_verbose=False)
            cell_count += label_method_data.X.data.size if isinstance(label_method_data.X, sciv.ul.sparse_data) else label_method_data.X[label_method_data.X != 0].size

            label_cell_type_sum = sciv.pp.adata_group(label_method_data, "f_cell_type", axis=1, method="sum").layers["sum"]
            cell_type_count += label_cell_type_sum.data.size if isinstance(label_cell_type_sum, sciv.ul.sparse_data)\
                else label_cell_type_sum[label_cell_type_sum != 0].size

        data_dict.append(
            {
                "method": _method_,
                "item": "cell_enrich",
                "count": cell_count
            }
        )
        data_dict.append(
            {
                "method": _method_,
                "item": "cell_type_enrich",
                "count": cell_type_count
            }
        )

    print(data_dict)
    enrich_data = pd.DataFrame(data_dict, columns=columns)
    enrich_data.to_csv(f"{database_path}/sc_variant_sciv/table/statistics_count_susie.txt", sep="\t", header=True, index=False, lineterminator="\n", encoding="utf-8")


def process_distribution():

    for _method_ in ["sciv"]:

        all_kl_score_list: list = []

        trait_info: DataFrame = None

        for sample_id, label in zip(sample_info["f_sample_id"], sample_info["f_label"]):
            print(f"Start read {sample_id} - {label} - {_method_}...")

            trs_sisue_data = sciv.fl.read_h5ad(f"{database_path}/sc_variant_sciv/table/trs_big_susie/{label}/{label}_trs_{_method_}.h5ad")

            if trait_info is None:
                trait_info = trs_sisue_data.var

            trs_finemap_data = sciv.fl.read_h5ad(f"{database_path}/sc_variant_sciv/table/trs_big/{label}/{label}_trs_{_method_}.h5ad")
            trs_finemap_data = trs_finemap_data[:, trait_info.index]

            trs_finemap_matrix = sciv.ul.to_dense(trs_finemap_data.X)
            trs_sisue_matrix = sciv.ul.to_dense(trs_sisue_data.X)

            del trs_sisue_data, trs_finemap_data

            kl_score_list = []

            for i in range(trs_sisue_matrix.shape[1]):
                divergence = sciv.tl.kl_divergence(trs_finemap_matrix[:, i].astype(float).flatten(), trs_sisue_matrix[:, i].astype(float).flatten())
                kl_score_list.append(divergence)

            all_kl_score_list.append(kl_score_list)

        kl_adata = AnnData(np.array(all_kl_score_list), var=trait_info, obs=sample_info)
        util.makedirs(f"{database_path}/sc_variant_sciv/kl_data")
        sciv.fl.save_h5ad(kl_adata, f"{database_path}/sc_variant_sciv/kl_data/trs_fine_mapping_kl_score_{_method_}.h5ad")

        kl_data = sciv.pp.adata_map_df(kl_adata, "f_kl_score")
        kl_data["f_method"] = _method_
        kl_data["f_trait_name"] = kl_data["f_trait"]
        kl_data = kl_data[["f_trait_id", "f_trait_code", "f_trait_name", "f_sample_id", "f_label", "f_sample_name", "f_kl_score", "f_method"]]
        kl_data.to_csv(f"{database_path}/sc_variant_sciv/kl_data/t_{_method_}_trs_kl_data.txt", sep="\t", header=True, index=False, encoding="utf-8")


def process_distribution_service(group_count: int = 100):
    import anndata as ad

    def _safe_kl_divergence_(p, q, epsilon: float = 1e-10) -> float:
        # Ensure p and q are probability distributions
        p = p.flatten()
        q = q.flatten()
        # Smoothing: add small value to q to avoid zeros
        p = p + epsilon
        p = p / np.sum(p)
        q = q + epsilon
        q = q / np.sum(q)
        kl = np.sum(p * np.log((p / q) + epsilon))
        return kl

    def kl_divergence(data1, data2) -> float:
        from scipy import stats
        data1 = np.array(data1).flatten()
        data2 = np.array(data2).flatten()
        entropy = stats.entropy(data1, data2)
        if np.any(np.isnan(entropy)) or np.any(np.isinf(entropy)):
            entropy = _safe_kl_divergence_(data1, data2)
        return entropy

    def adata_map_df(
        data: AnnData,
        column: str = "value"
    ) -> DataFrame:
        # get group information
        data_obs: DataFrame = data.obs.copy()
        data_var: DataFrame = data.var.copy()
        # rename index
        __on__: str = "on_5645465353221"
        data_var.rename_axis("y_index", inplace=True)
        data_var.reset_index(inplace=True)
        data_var["on_"] = __on__
        data_obs.rename_axis("x_index", inplace=True)
        data_obs.reset_index(inplace=True)
        data_obs["on_"] = __on__
        # create data
        data_df: DataFrame = data_var.merge(data_obs, on="on_", how="outer")
        data_df.drop(["on_"], axis=1, inplace=True)
        data_df[column] = data.X.T.flatten()
        return data_df

    kl_data_all_list = []

    service_path: str = "<$path>"

    service_sample_info = pd.read_table(f"{service_path}/download/overview/sample_info_with_age_sex_drug.txt")
    service_sample_info.index = service_sample_info["f_sample_id"].astype(str)

    for _method_ in ["gchromvar", "scavenge", "sciv"]:
        all_kl_score_list: list = []
        trait_info: DataFrame = None
        for sample_id, label in zip(service_sample_info["f_sample_id"], service_sample_info["f_label"]):
            print(f"Start read {sample_id} - {label} - {_method_}...")
            trs_sisue_data = ad.read_h5ad(f"{service_path}/download/trs_big_susie/{label}/{label}_trs_{_method_}.h5ad")
            if trait_info is None:
                trait_info = trs_sisue_data.var
            trs_sisue_matrix = trs_sisue_data.X.todense()
            del trs_sisue_data
            kl_score_list = []
            for i in range(trs_sisue_matrix.shape[1]):
                group_index = int(trait_info.iloc[i]["f_trait_id"].split("_")[2]) % group_count
                trs_finemap_data = ad.read_h5ad(f"{service_path}/trs/{label}/chunk/{label}_{group_index}_trs_{_method_}.h5ad")
                trs_finemap_matrix = trs_finemap_data[:, trait_info.iloc[i]["f_trait_id"]].X.todense()
                del trs_finemap_data
                a_value = np.array(trs_finemap_matrix.astype(float)).flatten()
                b_value = np.array(trs_sisue_matrix[:, i].astype(float)).flatten()
                if _method_ == "gchromvar":
                    if (a_value.max() - a_value.min()) != 0:
                        a_value = (a_value - a_value.min()) / (a_value.max() - a_value.min())
                    if (b_value.max() - b_value.min()) != 0:
                        b_value = (b_value - b_value.min()) / (b_value.max() - b_value.min())
                divergence = kl_divergence(a_value, b_value)
                kl_score_list.append(divergence)
            all_kl_score_list.append(kl_score_list)
        kl_adata = AnnData(np.array(all_kl_score_list), var=trait_info, obs=service_sample_info)
        util.makedirs(f"{service_path}/kl_data")
        kl_adata.write_h5ad(Path(f"{service_path}/kl_data/trs_fine_mapping_kl_score_{_method_}.h5ad"), compression='gzip')
        kl_data = adata_map_df(kl_adata, "f_kl_score")
        kl_data["f_method"] = _method_
        if "f_trait_name" not in kl_data.columns:
            kl_data["f_trait_name"] = kl_data["f_trait"]
        kl_data = kl_data[["f_trait_id", "f_trait_code", "f_trait_name", "f_sample_id", "f_label", "f_sample_name", "f_kl_score", "f_method"]]
        kl_data_all_list.append(kl_data)
        kl_data.to_csv(f"{service_path}/kl_data/t_{_method_}_trs_kl_data.txt", sep="\t", header=True, index=False, encoding="utf-8")

    kl_data_all = pd.concat(kl_data_all_list, axis=0)
    kl_data_all.to_csv(f"{service_path}/kl_data/t_trs_kl_data.txt", sep="\t", header=True, index=False, encoding="utf-8")

if __name__ == '__main__':
    print("run...")

    util = sciv.ul.file_method("SCIV")

    base_path: str = "/public/home/lcq/yuzhengmin/data/keti"
    # base_path: str = "/public/home/ac1dyrvmyl/keti"

    sc_atac_path: str = f"{base_path}/scATAC"
    database_path: str = f"{base_path}/database"
    variant_path: str = f"{database_path}/sc_variant_sciv/variant"

    # output path
    result_path: str = os.path.join(database_path, "sc_variant_sciv", "result")

    # Read the sample file
    sample_info = pd.read_table("../scATAC/data/sample_info_with_age_sex_drug.txt")

    identifier_list: list = list(sample_info["f_label"])

    trait_info_file: str = "../variant/result/trait_info.txt"

    # run_sciv_trs()
    process_sc_variant_data()
    process_enriched_sample_trait()
    form_enriched_sample_file()
    get_statistics_count()
    enriched_data_chunk()
    create_enrich_sql()

    trait_info_file_susie: str = "../variant/result/trait_info_susie.xlsx"

    # SuSiE
    process_sc_variant_data_susie()
    process_enriched_sample_trait_susie()
    form_enriched_sample_file_susie()
    get_statistics_count_susie()

    # distribution
    process_distribution()
    # process_distribution_service() # web service run
