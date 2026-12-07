# Microsoft Fabric: Build End-to-End Data Pipelines

Emmanuel Corels Academy

Go beyond a successful demo run. In this 15-hour video course, you will build a retail-orders pipeline in Microsoft Fabric from workspace setup and OneLake landing through Dataflow Gen2 transformation, reporting, orchestration, scheduling, and operations. You will work with synthetic files that include normal, incomplete, malformed, and duplicate batches, so you can practice making problems visible instead of silently publishing bad results. The course culminates in an operator-ready handover with reporting tables, quality results, run status, access decisions, and a recovery runbook. Allow an additional 15 hours and 15 minutes for the suggested independent practice. Basic SQL and data concepts are recommended; advanced coding and Spark experience are not required.

## Using these materials

Work through the modules in order. Each lesson page identifies its objective and supplied resources. Read setup instructions in each resource before running commands; examples can be lesson-specific rather than parts of one runnable application. Use an isolated practice environment and synthetic data, not production credentials or systems. Cloud and hosted-service exercises may incur charges; review prerequisites and cleanup instructions first.

Start with the [retail lab route](LAB-ROUTE.md) for dataset boundaries, the shared project contract, and the difference between offline checks and observed Fabric runs.

Expected results in exercises are expectations, not a claim that a test was executed on your machine. Retain your observations and compare them with the stated checks.

## Curriculum

### 1. Welcome to Microsoft Fabric Pipelines

- [1. Course Introduction and Landing-Page Video](modules/01/lessons/01-course-introduction-and-landing-page-video/README.md)
- [2. What End-to-End Data Engineering Means](modules/01/lessons/02-what-end-to-end-data-engineering-means/README.md)
- [3. Meet Microsoft Fabric Experiences](modules/01/lessons/03-meet-microsoft-fabric-experiences/README.md)
- [4. Define the Retail Pipeline Outcome](modules/01/lessons/04-define-the-retail-pipeline-outcome/README.md)
- [5. Choose the Lab Scope and Sample Data](modules/01/lessons/05-choose-the-lab-scope-and-sample-data/README.md)
- [6. Create the Project Inventory](modules/01/lessons/06-create-the-project-inventory/README.md)

### 2. Workspaces, Tenants and Fabric Foundations

- [7. Fabric Tenants and Capacity](modules/02/lessons/07-fabric-tenants-and-capacity/README.md)
- [8. Workspace Roles and Ownership](modules/02/lessons/08-workspace-roles-and-ownership/README.md)
- [9. Fabric Items and Experiences](modules/02/lessons/09-fabric-items-and-experiences/README.md)
- [10. Development and Production Boundaries](modules/02/lessons/10-development-and-production-boundaries/README.md)
- [11. Naming, Tags and Descriptions](modules/02/lessons/11-naming-tags-and-descriptions/README.md)
- [12. Milestone 1: Build the Empty Solution](modules/02/lessons/12-milestone-1-build-the-empty-solution/README.md)

### 3. OneLake and Lakehouse Fundamentals

- [13. What OneLake Provides](modules/03/lessons/13-what-onelake-provides/README.md)
- [14. Lakehouse Items and Their Surfaces](modules/03/lessons/14-lakehouse-items-and-their-surfaces/README.md)
- [15. Delta Tables and Parquet Files](modules/03/lessons/15-delta-tables-and-parquet-files/README.md)
- [16. Medallion Zones for the Case Study](modules/03/lessons/16-medallion-zones-for-the-case-study/README.md)
- [17. Shortcuts and Data Location Choices](modules/03/lessons/17-shortcuts-and-data-location-choices/README.md)
- [18. Inspect the Lakehouse](modules/03/lessons/18-inspect-the-lakehouse/README.md)

### 4. Ingest Files into OneLake

- [19. File Sources and Formats](modules/04/lessons/19-file-sources-and-formats/README.md)
- [20. Upload and Copy into the Landing Zone](modules/04/lessons/20-upload-and-copy-into-the-landing-zone/README.md)
- [21. Source Metadata and Batch Folders](modules/04/lessons/21-source-metadata-and-batch-folders/README.md)
- [22. Schema Drift and Late Files](modules/04/lessons/22-schema-drift-and-late-files/README.md)
- [23. Incremental Versus Full Loads](modules/04/lessons/23-incremental-versus-full-loads/README.md)
- [24. Milestone 2: Land the Retail Files](modules/04/lessons/24-milestone-2-land-the-retail-files/README.md)

### 5. Ingest from Source Systems and Parameters

- [25. Connector Choices and Gateways](modules/05/lessons/25-connector-choices-and-gateways/README.md)
- [26. Connection and Credential Boundaries](modules/05/lessons/26-connection-and-credential-boundaries/README.md)
- [27. Parameterize Paths and Dates](modules/05/lessons/27-parameterize-paths-and-dates/README.md)
- [28. Copy Activity Settings](modules/05/lessons/28-copy-activity-settings/README.md)
- [29. Metadata-Driven Ingestion](modules/05/lessons/29-metadata-driven-ingestion/README.md)
- [30. Test an Alternate Source Route](modules/05/lessons/30-test-an-alternate-source-route/README.md)

### 6. Dataflow Gen2: Build Transformation Steps

- [31. Dataflow Gen2 Role in Fabric](modules/06/lessons/31-dataflow-gen2-role-in-fabric/README.md)
- [32. Connect to the Landing Data](modules/06/lessons/32-connect-to-the-landing-data/README.md)
- [33. Power Query Transformations](modules/06/lessons/33-power-query-transformations/README.md)
- [34. Set Types and Normalize Values](modules/06/lessons/34-set-types-and-normalize-values/README.md)
- [35. Handle Errors and Invalid Rows](modules/06/lessons/35-handle-errors-and-invalid-rows/README.md)
- [36. Milestone 3: Create the Validated Orders Flow](modules/06/lessons/36-milestone-3-create-the-validated-orders-flow/README.md)

### 7. Dataflow Gen2: Joins, Enrichment and Destinations

- [37. Reference Tables and Joins](modules/07/lessons/37-reference-tables-and-joins/README.md)
- [38. Avoid Row Multiplication](modules/07/lessons/38-avoid-row-multiplication/README.md)
- [39. Derived Business Columns](modules/07/lessons/39-derived-business-columns/README.md)
- [40. Parameters and Query Folding Awareness](modules/07/lessons/40-parameters-and-query-folding-awareness/README.md)
- [41. Write to Lakehouse Tables](modules/07/lessons/41-write-to-lakehouse-tables/README.md)
- [42. Validate Dataflow Outputs](modules/07/lessons/42-validate-dataflow-outputs/README.md)

### 8. Lakehouse Tables and Reporting Models

- [43. Fact and Dimension Thinking](modules/08/lessons/43-fact-and-dimension-thinking/README.md)
- [44. Create Gold Reporting Tables](modules/08/lessons/44-create-gold-reporting-tables/README.md)
- [45. Keys, Nulls and Unknown Members](modules/08/lessons/45-keys-nulls-and-unknown-members/README.md)
- [46. Partition and File Layout Basics](modules/08/lessons/46-partition-and-file-layout-basics/README.md)
- [47. Query the SQL Endpoint](modules/08/lessons/47-query-the-sql-endpoint/README.md)
- [48. Milestone 4: Publish the Reporting Layer](modules/08/lessons/48-milestone-4-publish-the-reporting-layer/README.md)

### 9. Pipeline Orchestration Fundamentals

- [49. Pipeline Activities and Dependencies](modules/09/lessons/49-pipeline-activities-and-dependencies/README.md)
- [50. Success, Failure and Completion Paths](modules/09/lessons/50-success-failure-and-completion-paths/README.md)
- [51. Parameters, Expressions and Variables](modules/09/lessons/51-parameters-expressions-and-variables/README.md)
- [52. Control Tables and Run Metadata](modules/09/lessons/52-control-tables-and-run-metadata/README.md)
- [53. Parallelism and Ordering](modules/09/lessons/53-parallelism-and-ordering/README.md)
- [54. Build the First Full Run](modules/09/lessons/54-build-the-first-full-run/README.md)

### 10. Scheduling, Triggers and Incremental Processing

- [55. On-Demand and Scheduled Runs](modules/10/lessons/55-on-demand-and-scheduled-runs/README.md)
- [56. Event-Based File Arrival](modules/10/lessons/56-event-based-file-arrival/README.md)
- [57. Watermarks and Processed Batches](modules/10/lessons/57-watermarks-and-processed-batches/README.md)
- [58. Late and Backfilled Data](modules/10/lessons/58-late-and-backfilled-data/README.md)
- [59. Concurrency and Overlap](modules/10/lessons/59-concurrency-and-overlap/README.md)
- [60. Milestone 5: Schedule the Daily Load](modules/10/lessons/60-milestone-5-schedule-the-daily-load/README.md)

### 11. Data Quality Rules and Reconciliation

- [61. Define Quality Dimensions](modules/11/lessons/61-define-quality-dimensions/README.md)
- [62. Row-Count and Control-Total Checks](modules/11/lessons/62-row-count-and-control-total-checks/README.md)
- [63. Business Rule Checks](modules/11/lessons/63-business-rule-checks/README.md)
- [64. Schema and Freshness Checks](modules/11/lessons/64-schema-and-freshness-checks/README.md)
- [65. Quality Results as Data](modules/11/lessons/65-quality-results-as-data/README.md)
- [66. Milestone 6: Block an Invalid Batch](modules/11/lessons/66-milestone-6-block-an-invalid-batch/README.md)

### 12. Monitoring, Run History and Operational Evidence

- [67. Pipeline Run Details](modules/12/lessons/67-pipeline-run-details/README.md)
- [68. Dataflow Refresh History](modules/12/lessons/68-dataflow-refresh-history/README.md)
- [69. Capacity and Runtime Signals](modules/12/lessons/69-capacity-and-runtime-signals/README.md)
- [70. Lineage and Impact](modules/12/lessons/70-lineage-and-impact/README.md)
- [71. Operational Dashboard](modules/12/lessons/71-operational-dashboard/README.md)
- [72. Milestone 7: Produce a Run Review](modules/12/lessons/72-milestone-7-produce-a-run-review/README.md)

### 13. Failure Handling, Recovery and Reruns

- [73. Classify Failure Types](modules/13/lessons/73-classify-failure-types/README.md)
- [74. Retry and Timeout Choices](modules/13/lessons/74-retry-and-timeout-choices/README.md)
- [75. Quarantine and Reject Paths](modules/13/lessons/75-quarantine-and-reject-paths/README.md)
- [76. Rerun from a Safe Boundary](modules/13/lessons/76-rerun-from-a-safe-boundary/README.md)
- [77. Notify and Escalate](modules/13/lessons/77-notify-and-escalate/README.md)
- [78. Milestone 8: Recover a Failed Batch](modules/13/lessons/78-milestone-8-recover-a-failed-batch/README.md)

### 14. Access Controls, Governance and Safe Sharing

- [79. Workspace Roles in Practice](modules/14/lessons/79-workspace-roles-in-practice/README.md)
- [80. Item and Data Permissions](modules/14/lessons/80-item-and-data-permissions/README.md)
- [81. Pipeline and Connection Credentials](modules/14/lessons/81-pipeline-and-connection-credentials/README.md)
- [82. OneLake Security and Sensitivity](modules/14/lessons/82-onelake-security-and-sensitivity/README.md)
- [83. Separate Raw and Curated Access](modules/14/lessons/83-separate-raw-and-curated-access/README.md)
- [84. Review and Remove Access](modules/14/lessons/84-review-and-remove-access/README.md)

### 15. Capstone: Retail Orders Pipeline and Operations Handover

- [85. Review the Capstone Contract](modules/15/lessons/85-review-the-capstone-contract/README.md)
- [86. Build or Finalize the Full Pipeline](modules/15/lessons/86-build-or-finalize-the-full-pipeline/README.md)
- [87. Process a Complete Batch](modules/15/lessons/87-process-a-complete-batch/README.md)
- [88. Process Incomplete and Failed Batches](modules/15/lessons/88-process-incomplete-and-failed-batches/README.md)
- [89. Present Monitoring and Recovery](modules/15/lessons/89-present-monitoring-and-recovery/README.md)
- [90. Project 1: Handover the Solution](modules/15/lessons/90-project-1-handover-the-solution/README.md)
