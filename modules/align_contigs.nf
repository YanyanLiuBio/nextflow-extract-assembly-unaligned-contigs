process ALIGN_CONTIGS {
    tag "${sample_id}"

    input:
    tuple val(sample_id), path(contigs), path(reference)

    output:
    tuple val(sample_id), path(contigs), path("unmapped_contig_ids.txt")

    script:
    """
    minimap2 -ax asm5 ${reference} ${contigs} > ${sample_id}.sam
    samtools view -bS ${sample_id}.sam | samtools sort -o ${sample_id}.sorted.bam
    samtools index ${sample_id}.sorted.bam
    samtools view -f 4 ${sample_id}.sorted.bam | cut -f1 | sort -u > unmapped_contig_ids.txt
    """
}
