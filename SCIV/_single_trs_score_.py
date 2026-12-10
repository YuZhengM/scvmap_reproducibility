#!/usr/bin/env python
# -*- coding: UTF-8 -*-

import os.path

import numpy as np
import pandas as pd
import anndata as ad
from anndata import AnnData
from pandas import DataFrame
from tqdm import tqdm


def process_distribution_service(group_count: int = 100):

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
        data_df[column] = data.X.todense().T.A.flatten()
        return data_df

    service_path: str = "<$path>"

    service_sample_info = pd.read_table(f"{service_path}/download/overview/sample_info_with_age_sex_drug.txt")
    service_sample_info.index = service_sample_info["f_sample_id"].astype(str)

    # for sample_id, genome, label in zip(service_sample_info["f_sample_id"], service_sample_info["f_genome"], service_sample_info["f_label"]):
    #     print(f"Start read {sample_id} - {label} - SuSiE...")
    #     trs_sisue_data = ad.read_h5ad(f"{service_path}/download/trs_big_susie/{label}/{label}_trs_gchromvar.h5ad")
    #     trs_sisue_df = adata_map_df(trs_sisue_data, "gchromvar_z_score")[[
    #         "f_trait_id", "f_trait_code", "f_trait_abbr", "f_trait",
    #         "f_sample_id", "f_barcodes", "f_cell_type", "f_sample", "f_umap_x", "f_umap_y", "gchromvar_z_score"
    #     ]]
    #     del trs_sisue_data
    #     trs_sisue_df.index = trs_sisue_df["f_trait_id"].astype(str) + "__" + trs_sisue_df["f_barcodes"].astype(str)
    #     # SCAVENGE
    #     scavenge_sisue_df = adata_map_df(
    #         ad.read_h5ad(f"{service_path}/download/trs_big_susie/{label}/{label}_trs_scavenge.h5ad"),
    #         "scavenge_trs"
    #     )[["f_trait_id", "f_barcodes", "scavenge_trs"]]
    #     scavenge_sisue_df.index = scavenge_sisue_df["f_trait_id"].astype(str) + "__" + scavenge_sisue_df["f_barcodes"].astype(str)
    #     trs_sisue_df["scavenge_trs"] = trs_sisue_df.index.map(scavenge_sisue_df["scavenge_trs"].to_dict())
    #     del scavenge_sisue_df
    #     # SCIV
    #     sciv_sisue_df = adata_map_df(
    #         ad.read_h5ad(f"{service_path}/download/trs_big_susie/{label}/{label}_trs_sciv.h5ad"),
    #         "sciv_trs"
    #     )[["f_trait_id", "barcodes", "sciv_trs"]]
    #     sciv_sisue_df.index = sciv_sisue_df["f_trait_id"].astype(str) + "__" + sciv_sisue_df["barcodes"].astype(str)
    #     trs_sisue_df["sciv_trs"] = trs_sisue_df.index.map(sciv_sisue_df["sciv_trs"].to_dict())
    #     del sciv_sisue_df
    #     # output
    #     trait_code_list = trs_sisue_df["f_trait_code"].unique().tolist()
    #     for _trait_code_ in tqdm(trait_code_list):
    #         _trait_trs_sisue_df_ = trs_sisue_df[trs_sisue_df["f_trait_code"] == _trait_code_]
    #         _trait_trs_sisue_df_.to_csv(f"{service_path}/download/trs_susie/{label}/{label}__{genome}__{_trait_code_}_trs_data.txt.gz", sep="\t", index=False, encoding="utf-8", lineterminator="\n", compression="gzip")
    #         del _trait_trs_sisue_df_
    #     del trs_sisue_df

    for sample_id, genome, label in zip(service_sample_info["f_sample_id"], service_sample_info["f_genome"], service_sample_info["f_label"]):
        for group_index in range(group_count):
            print(f"Start read {sample_id} - {label} - FINEMAP - {group_index}...")
            trs_finemap_data = ad.read_h5ad(f"{service_path}/trs/{label}/chunk/{label}_{group_index}_trs_gchromvar.h5ad")
            trs_finemap_df = adata_map_df(trs_finemap_data, "gchromvar_z_score")[[
                "f_trait_id", "f_trait_code", "f_trait_abbr", "f_trait",
                "f_sample_id", "f_barcodes", "f_cell_type", "f_sample", "f_umap_x", "f_umap_y", "gchromvar_z_score"
            ]]
            trait_code_list = trs_finemap_df["f_trait_code"].unique().tolist()
            file_exist_list = []
            for _trait_code_ in trait_code_list:
                file_exist_list.append(os.path.exists(f"{service_path}/download/trs/{label}/{label}__{genome}__{_trait_code_}_trs_data.txt.gz"))
            if np.all(file_exist_list):
                del trs_finemap_data, trs_finemap_df, trait_code_list, file_exist_list
                continue
            del trs_finemap_data
            trs_finemap_df.index = trs_finemap_df["f_trait_id"].astype(str) + "__" + trs_finemap_df["f_barcodes"].astype(str)
            # SCAVENGE
            scavenge_finemap_df = adata_map_df(
                ad.read_h5ad(f"{service_path}/trs/{label}/chunk/{label}_{group_index}_trs_scavenge.h5ad"),
                "scavenge_trs"
            )[["f_trait_id", "f_barcodes", "scavenge_trs"]]
            scavenge_finemap_df.index = scavenge_finemap_df["f_trait_id"].astype(str) + "__" + scavenge_finemap_df["f_barcodes"].astype(str)
            trs_finemap_df["scavenge_trs"] = trs_finemap_df.index.map(scavenge_finemap_df["scavenge_trs"].to_dict())
            del scavenge_finemap_df
            # SCIV
            sciv_finemap_df = adata_map_df(
                ad.read_h5ad(f"{service_path}/trs/{label}/chunk/{label}_{group_index}_trs_sciv.h5ad"),
                "sciv_trs"
            )[["f_trait_id", "barcodes", "sciv_trs"]]
            sciv_finemap_df.index = sciv_finemap_df["f_trait_id"].astype(str) + "__" + sciv_finemap_df["barcodes"].astype(str)
            trs_finemap_df["sciv_trs"] = trs_finemap_df.index.map(sciv_finemap_df["sciv_trs"].to_dict())
            del sciv_finemap_df
            # output
            for _trait_code_ in tqdm(trait_code_list):
                _trait_trs_finemap_df_ = trs_finemap_df[trs_finemap_df["f_trait_code"] == _trait_code_]
                _trait_trs_finemap_df_.to_csv(f"{service_path}/download/trs/{label}/{label}__{genome}__{_trait_code_}_trs_data.txt.gz", sep="\t", index=False, encoding="utf-8", lineterminator="\n", compression="gzip")
                del _trait_trs_finemap_df_
            del trs_finemap_df


if __name__ == '__main__':
    print("run...")

    process_distribution_service() # web service run
