# Supplementary Tables

Supplementary Tables 2 and 5–11 are sheets of [`Supplementary_Tables.xlsx`](Supplementary_Tables.xlsx); each sheet starts with the table caption, followed by the column header. Supplementary Tables 1, 3 and 4 are too large for a spreadsheet and are provided as files in this folder. Supplementary Table 11 is also provided as a BED file.

| Table | Content | Location |
|---|---|---|
| Supplementary Table 1 | Genome-wide TransMap *trans*-MaxPIP annotations (TransMap-eGene, TransMap-local, TransMap-global) | [`Supplementary_Table_1_TransMap_MaxPIP_annotations/`](Supplementary_Table_1_TransMap_MaxPIP_annotations) |
| Supplementary Table 2 | 28 brain-related GWAS traits in Figure 2e (sample size, λGC, reference) | `Supplementary_Tables.xlsx`, sheet `TableS2` |
| Supplementary Table 3 | *Trans*-only colocalization results (152,836 independent loci) | [`Supplementary_Table_3_TransMap_trans_colocalization.bed.gz`](Supplementary_Table_3_TransMap_trans_colocalization.bed.gz) |
| Supplementary Table 4 | 49,532 colocalization events linked to at least one proximal *cis*-eQTL or *trans*-biomarker-QTL | [`Supplementary_Table_4_TransMap_cis_trans_colocalization.bed.gz`](Supplementary_Table_4_TransMap_cis_trans_colocalization.bed.gz) |
| Supplementary Table 5 | 1,639 human transcription factors | `Supplementary_Tables.xlsx`, sheet `TableS5` |
| Supplementary Table 6 | Colocalized variants at conserved positions (Zoonomia primate PhastCons > 0.9) with scores | `Supplementary_Tables.xlsx`, sheet `TableS6` |
| Supplementary Table 7 | 4,023 *cis*–*trans* colocalization events and their initiating–recipient cell-type configurations | `Supplementary_Tables.xlsx`, sheet `TableS7` |
| Supplementary Table 8 | 190 Reactome pathways (nominal P < 0.01; 41 at FDR < 5%) for *cis*-excitatory neuron to *trans*-glia (Ast, Mic, Oli, OPC) events | `Supplementary_Tables.xlsx`, sheet `TableS8` |
| Supplementary Table 9 | SEC61G event: excitatory-neuron *cis*-eQTL colocalized with microglial *trans*-eGene and *trans*-eProgram QTL, with genes in Programs 31 and 100 | `Supplementary_Tables.xlsx`, sheet `TableS9` |
| Supplementary Table 10 | GDA event: excitatory-neuron *cis*-eQTL colocalized with a 97-gene astrocytic *trans*-eProgram and 9 glycoprotein QTL, with genes in Program 80 | `Supplementary_Tables.xlsx`, sheet `TableS10` |
| Supplementary Table 11 | 118 colocalization events involving AD GWAS and at least one molecular QTL | `Supplementary_Tables.xlsx`, sheet `TableS11`; [`Supplementary_Table_11_TransMap_AD_colocalization.bed.gz`](Supplementary_Table_11_TransMap_AD_colocalization.bed.gz) |

## Supplementary Table 1: TransMap *trans*-MaxPIP annotations

Genome-wide S-LDSC annotations, one folder per TransMap scale and one `.annot.gz` per chromosome (1–22), in the format of the ColocBoost MaxVCP annotation release. Rows are the 1000 Genomes EUR reference SNPs used for S-LDSC (GRCh38 positions), with columns `CHR`, `BP`, `SNP`, `CM` and `ANNOT`. `ANNOT` is the MaxPIP of the SNP: the maximum SuSiE posterior inclusion probability over all 95% credible sets containing it, across phenotypes and the nine contexts, and 0 for SNPs in no credible set.

| Folder | Phenotypes | SNPs with MaxPIP > 0 |
|---|---|---|
| `TransMap_eGene_maxPIP` | individual *trans*-eGenes | 1,833,949 |
| `TransMap_local_maxPIP` | Hotspot-module WPCs (minimum module size 10, 30 and 50) | 1,112,098 |
| `TransMap_global_maxPIP` | transCCA global programs (leave-one-chromosome-out) | 167,060 |

## Supplementary Tables 3, 4 and 11: colocalization BED files

Gzipped BED files in the format of the ColocBoost Supplementary Table S1 release. Each row is one variant in one independent colocalization locus; rows are sorted by locus index (`cos_ID`) and then position. Colocalization confidence sets (CoS) whose variants overlap were merged into one independent locus, and the variant colocalization probability (VCP) is the maximum over the merged CoS.

- **Supplementary Table 3**: *trans*-only colocalization among *trans*-eGenes, *trans*-eProgram WPCs (TransMap-local) and *trans*-biomarker QTL (protein, glycoprotein, metabolite) across 1,361 LD blocks (152,836 independent loci). TransMap-global programs were not included in colocalization.
- **Supplementary Table 4**: *cis*–*trans* colocalization events after merging ROSMAP *cis*-eQTL CoS with the *trans*-only CoS (49,532 events: loci with a *trans*-eGene or *trans*-eProgram supported by a *cis*-eQTL or a biomarker-QTL; Figure 3a). `cos_ID` keeps the locus index of the merged analysis, so the numbering has gaps.
- **Supplementary Table 11**: AD GWAS (Bellenguez et al.) colocalization with ROSMAP *cis*-eQTL, *trans*-eGene, *trans*-eProgram and *trans*-biomarker QTL, retained with `get_robust_colocalization(cos_npc_cutoff = 0.5, npc_outcome_cutoff = 0.2, pvalue_cutoff = 1e-4)`. The 237 AD-focal CoS are merged into 118 signals (same chromosome and ≥50% shared variants of the smaller CoS, or the same top variant); `cos_ID` = `ind_cos_<signal>` matches the `signal` index of Figure 6a and sheet `TableS11`.

| Column Name | Description |
|---|---|
| `#chr`, `start`, `end` | Variant position (GRCh38; `start` = `end`). |
| `a1`, `a2` | Alternate and reference allele. |
| `variant_ID` | `chr:pos:ref:alt`. |
| `gene_ID` | Colocalized phenotypes separated by `; `: `<context>_cis_egene_<ENSG>`, `<context>_trans_egene_<ENSG>`, `<context>_trans_eprogram_program<k>_mingene<m>_WPC<j>` (Hotspot module *k* at minimum module size *m*, whitened PC *j*), `trans_biomarker_protein_<ENSG>`, `trans_biomarker_glycoprotein_gp_<k>`, `trans_biomarker_metabolomics_<metabolite>`, or `AD_Bellenguez_2026`. Contexts: Mic, Ast, Oli, Exc, Inh, OPC (snRNA-seq pseudobulk), DLPFC, AC, PCC (bulk RNA-seq). |
| `cos_ID` | Independent locus index. |
| `vcp` | Variant colocalization probability (maximum over the CoS merged into the locus). |
