# Seven-model Snowflake project

Use the ZIP or apply the patch to c9cad4a. Use a development target and verify that both sources use the same local time and represent the same city. If weather covers several cities, set weather_city under top-level vars in dbt_project.yml to the exact trimmed city. Trips have no city key.

Run in order and stop on errors.

```sh
dbt seed
dbt test --select valid_trip_input one_weather_city month_seasons rider_types all_months
dbt build --full-refresh
dbt build
```

The last command exercises the incremental path. Run dbt build routinely so new dates and weather are rebuilt. Check that ride counts stay stable on an unchanged source. Input validation assumes one row per ride ID. Resolve duplicates upstream before merging.

The date dimension covers observed ride days only. BUSINESSDAY means Monday through Friday. Use trip_fact.start_time and hour_started_at for ride times. Daily weather ties use alphabetical order. Station records prefer the latest complete observation across both endpoints.

The default merge window begins 72 hours before the greatest stored start_time. For a wider window run dbt build --vars '{"trip_lookback_days": 14}'. Set a nonnegative integer. Older changes, source deletions, seed reclassifications and historical logic changes require dbt build --full-refresh with complete source history. Full-source checks and dimension scans still run.
