process EXTRACT_UNMAPPED_SEQS {
    tag "${sample_id}"

    input:
    tuple val(sample_id), path(contigs), path(ids)

    output:
    tuple val(sample_id), path("unmapped_contigs.fa")

    script:
    """
    seqtk subseq ${contigs} ${ids} > unmapped_contigs.fa
    """
}
