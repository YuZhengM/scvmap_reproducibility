


```shell
docker exec -it scvdb_mysql bash
```


```shell
mysql --local-infile=1 -u root -p </root/trait_sample/create_sample_enrich_sciv.sql
mysql --local-infile=1 -u root -p </root/trait_sample/create_trait_enrich_sciv.sql
```

