#!/usr/bin/env nextflow
nextflow.enable.dsl=2

include { ALIGN_CONTIGS } from './modules/align_unmapped_extract.nf'
include { EXTRACT_UNMAPPED_SEQS } from './modules/extract_unmapped_seqs.nf'

workflow {
  
    samplesheet = file(params.samplesheet)

    contigs_ch = Channel
        .fromPath(samplesheet)
        .splitCsv(header: false)
        .map { row ->
            def (sample_id, contig_fasta, reference_fa) = row
            tuple(sample_id, file(contig_fasta), file(reference_fa))
        }

    unmapped_ids_ch = ALIGN_CONTIGS(contigs_ch)

    unmapped_fa_ch = EXTRACT_UNMAPPED_SEQS( unmapped_ids_ch)
}
