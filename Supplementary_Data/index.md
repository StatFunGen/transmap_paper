# Supplementary Data

Numerical results underlying the figures are provided in the `data` folder of each figure.

- **AD_TransMap_colocalization.tsv**: TransMap colocalization results for AD GWAS (Bellenguez et al.) with ROSMAP *cis*-eQTL, *trans*-eGene-QTL, *trans*-eProgram-QTL and *trans*-biomarker QTL (protein, glycoprotein and metabolite). Each row is one AD-focal 95% colocalization confidence set (CoS) retained by ColocBoost `get_robust_colocalization(cos_npc_cutoff = 0.5, npc_outcome_cutoff = 0.2, pvalue_cutoff = 1e-4)`. These results underlie Figure 6. See [Figure 6d](../Main_Figures/Figure_6/Figure_6d.ipynb) for a walk-through of the table.

## Column Descriptions for AD_TransMap_colocalization.tsv

| Column Name | Type | Description |
|---|---|---|
| `focal_outcome` | character | Focal trait of the CoS (always `AD_Bellenguez_2026`). |
| `colocalized_outcomes` | character | Traits that colocalize within the CoS, separated by `; `. Names follow `{context}_{cis\|trans}_{gene\|local_program\|biomarker}_group{k}_{context}_{feature}`, where `feature` is an Ensembl gene ID, a *trans*-eProgram (`hotspot_module_*`) or a biomarker ID. |
| `cos_id` | character | ColocBoost CoS identifier within the analysis region (`cos{k}:y{i}_y{j}...`, listing the trait indices in that region). |
| `purity` | double | Minimum absolute LD correlation among variants in the CoS. |
| `top_variable` | character | Variant with the largest variant colocalization probability (VCP), `chr:pos:ref:alt` (GRCh38). |
| `top_variable_vcp` | double | VCP of `top_variable`. |
| `cos_npc` | double | Normalized probability that the CoS is a true colocalization. |
| `min_npc_outcome` | double | Minimum normalized probability across the colocalized traits. |
| `n_variables` | integer | Number of variants in the CoS. |
| `colocalized_index` | character | Indices of the CoS variants in the analysis region, separated by `; `. |
| `colocalized_variables` | character | CoS variants (`chr:pos:ref:alt`), separated by `; `. |
| `colocalized_variables_vcp` | double | VCP of each CoS variant, in the same order as `colocalized_variables`. |
| `region` | character | Analysis region (`chr:start-end`). Neighbouring regions overlap, so the same signal can appear in more than one row. |
| `minpv` | double | Minimum marginal p-value over the reported CoS variants for each trait, in the same order as `colocalized_outcomes`. A small number of values exceed 1e-4 (counted in the Figure 6d notebook). |

## Colocalization results (BED)

Three gzipped BED files in the format of the ColocBoost Supplementary Table S1 release. Each row is one variant in one independent colocalization locus; rows are sorted by locus index (`cos_ID`) and then position. Colocalization confidence sets (CoS) whose variants overlap were merged into one independent locus, and the variant colocalization probability (VCP) is the maximum over the merged CoS.

- **TransMap_trans_colocalization_export.bed.gz**: *trans*-only colocalization among *trans*-eGenes, *trans*-eProgram WPCs (TransMap-local) and *trans*-biomarker QTL (protein, glycoprotein, metabolite) across 1,361 LD blocks (152,836 independent loci). TransMap-global programs were not included in colocalization.
- **TransMap_cis_trans_colocalization_export.bed.gz**: *cis*–*trans* colocalization events after merging ROSMAP *cis*-eQTL CoS with the *trans*-only CoS (49,532 events: loci with a *trans*-eGene or *trans*-eProgram supported by a *cis*-eQTL or a biomarker-QTL; Figure 3a). `cos_ID` keeps the locus index of the merged analysis, so the numbering has gaps.
- **TransMap_AD_colocalization_export.bed.gz**: AD GWAS (Bellenguez et al. 2026) colocalization with ROSMAP *cis*-eQTL, *trans*-eGene, *trans*-eProgram and *trans*-biomarker QTL, retained with `get_robust_colocalization(cos_npc_cutoff = 0.5, npc_outcome_cutoff = 0.2, pvalue_cutoff = 1e-4)`. The 237 AD-focal CoS are merged into 118 signals (same chromosome and ≥50% shared variants of the smaller CoS, or the same top variant); `cos_ID` = `ind_cos_<signal>` matches the `signal` index of Figure 6a.

| Column Name | Description |
|---|---|
| `#chr`, `start`, `end` | Variant position (GRCh38; `start` = `end`). |
| `a1`, `a2` | Alternate and reference allele. |
| `variant_ID` | `chr:pos:ref:alt`. |
| `gene_ID` | Colocalized phenotypes separated by `; `: `<context>_cis_egene_<ENSG>`, `<context>_trans_egene_<ENSG>`, `<context>_trans_eprogram_program<k>_mingene<m>_WPC<j>` (Hotspot module *k* at minimum module size *m*, whitened PC *j*), `trans_biomarker_protein_<ENSG>`, `trans_biomarker_glycoprotein_gp_<k>`, `trans_biomarker_metabolomics_<metabolite>`, or `AD_Bellenguez_2026`. Contexts: Mic, Ast, Oli, Exc, Inh, OPC (snRNA-seq pseudobulk), DLPFC, AC, PCC (bulk RNA-seq). |
| `cos_ID` | Independent locus index. |
| `vcp` | Variant colocalization probability (maximum over the CoS merged into the locus). |

## TransMap MaxPIP annotations

Genome-wide S-LDSC annotations in `annotations_maxPIP/`, one folder per TransMap scale and one `.annot.gz` per chromosome (1–22), in the format of the ColocBoost MaxVCP annotation release. Rows are the 1000 Genomes EUR reference SNPs used for S-LDSC (GRCh38 positions), with columns `CHR`, `BP`, `SNP`, `CM` and `ANNOT`. `ANNOT` is the MaxPIP of the SNP: the maximum SuSiE posterior inclusion probability over all 95% credible sets containing it, across phenotypes and the nine contexts, and 0 for SNPs in no credible set.

| Folder | Phenotypes | SNPs with MaxPIP > 0 |
|---|---|---|
| `TransMap_eGene_maxPIP` | individual *trans*-eGenes | 1,833,949 |
| `TransMap_local_maxPIP` | Hotspot-module WPCs (minimum module size 10, 30 and 50) | 1,112,098 |
| `TransMap_global_maxPIP` | transCCA global programs (leave-one-chromosome-out) | 167,060 |
