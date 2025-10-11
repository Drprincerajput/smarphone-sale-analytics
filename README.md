# Smartphone Sale Analytics with dbt and PostgreSQL

Welcome to the Smartphone Sale Analytics project! This repository is a comprehensive, end-to-end demonstration of a modern data transformation pipeline built using dbt and PostgreSQL. It is designed as a portfolio piece to showcase best practices in analytics engineering.

![dbt Lineage Graph](https://user-images.githubusercontent.com/16231464/193427928-2c26e11f-c0f2-4b68-9b78-43093392330b.png)
*(Example dbt lineage graph)*

---

## 📋 Project Overview

This project simulates a real-world analytics workflow, transforming raw sales data into reliable, analysis-ready datasets. It covers the entire development lifecycle within dbt, from initial data loading to final documentation.

**Key Features Demonstrated:**
-   **Layered Data Modeling:** Using `staging` models for cleaning and `marts` models for business-level aggregation.
-   **Data Quality Assurance:** Implementing both generic (`not_null`, `unique`) and custom singular tests to ensure data integrity.
-   **DRY Principles with Macros:** Building a reusable Jinja macro for currency conversion to keep code clean and maintainable.
-   **Enriching Data with Seeds:** Integrating static data (e.g., brand information) into the pipeline using dbt seeds.
-   **Historical Data Tracking:** Capturing changes over time with dbt `snapshots` to create a Type 2 Slowly Changing Dimension.
-   **Comprehensive Documentation:** Generating a full data catalog with descriptions, tests, and lineage information, including documenting downstream `exposures` like BI dashboards.
-   **Version Control Hygiene:** A well-structured `.gitignore` file to keep the repository clean and professional.

## 🚀 Getting Started

Follow these instructions to get a copy of the project up and running on your local machine for development and testing purposes.

### Prerequisites

-   Git
-   Python (3.8 or higher)
-   dbt Core (`pip install dbt-core dbt-postgres`)
-   A running instance of PostgreSQL

### Setup and Installation

1.  **Clone the repository:**
    ```
    git clone https://github.com/Drprincerajput/smartphone-sale-analytics.git
    cd smartphone-sale-analytics
    ```

2.  **Configure your dbt profile:**
    -   Navigate to your `~/.dbt/` directory (or create it if it doesn't exist).
    -   Create a file named `profiles.yml` and add a connection profile for your PostgreSQL database. Use the `dbt/profiles.yml` in this repo as a template.

3.  **Install dbt packages:**
    -   This project uses `dbt_utils`. Install it by running:
    ```
    dbt deps
    ```

4.  **Load the Raw Data:**
    -   Connect to your PostgreSQL database.
    -   Ensure the `raw` schema and the `raw.smartphone_sales` table are created (see `models/sources.yml` for the table structure).
    -   Empty the table: `TRUNCATE TABLE raw.smartphone_sales;`
    -   Load the data from `data/raw_sales_data.csv` using the `COPY` command or your preferred database tool.

5.  **Load Seed Data:**
    -   Run the `dbt seed` command to load the `brand_info.csv` lookup table into your database.
    ```
    dbt seed
    ```

## ⚙️ How to Run the Project

Once set up, you can run the entire pipeline and view the documentation using these commands:

1.  **Run the models:**
    -   This will execute all models in the correct order.
    ```
    dbt run
    ```

2.  **Test the data:**
    -   This will run all generic and singular tests to validate data quality.
    ```
    dbt test
    ```

3.  **Create snapshots (optional):**
    -   To capture historical changes, run the snapshot command.
    ```
    dbt snapshot
    ```

4.  **Generate and view the documentation:**
    -   This builds your project's documentation website.
    ```
    dbt docs generate
    dbt docs serve
    ```
    -   Navigate to `http://localhost:8080` in your browser to explore the full data lineage graph, model descriptions, and test results.

## 📁 Project Structure

.
├── analyses # Exploratory SQL queries
├── data # Raw source data (not committed in a real project)
├── dbt_packages # Packages installed by dbt deps
├── macros # Custom, reusable Jinja macros
├── models # The core of the project
│ ├── staging # Models for cleaning and standardizing
│ └── marts # Business-facing, aggregated models
├── seeds # Static data files (lookup tables)
├── snapshots # Slowly Changing Dimension (SCD) configurations
├── target # Compiled SQL and run artifacts (ignored by .gitignore)
├── tests # Custom singular data tests
└── dbt_project.yml # The main configuration file for the project

---

This project was built as a guided learning exercise. Thank you for exploring it!
