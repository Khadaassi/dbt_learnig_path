# dbt_learnig_path
## Overview
This project demonstrates a learning path for dbt (data build tool) integrated with Snowflake as the data warehouse.

## Getting Started
- Install dependencies: `pip install -r requirements.txt`
- Configure your Snowflake credentials in `~/.dbt/profiles.yml`
- Run `cd nyc_taxi` then `dbt debug` to verify the connection

## Project Structure
- `models/` - dbt models (SQL files)
- `tests/` - Data quality tests
- `macros/` - Reusable dbt functions
- `dbt_project.yml` - Project configuration

## Key Commands
```bash
dbt run      # Execute models
dbt test     # Run tests
dbt docs generate  # Create documentation
```

## Resources
- [dbt Documentation](https://docs.getdbt.com)
- [Snowflake Guide](https://docs.snowflake.com)

## Learning Objectives
- Master dbt fundamentals
- Build efficient data pipelines
- Implement data quality checks
- Optimize Snowflake queries