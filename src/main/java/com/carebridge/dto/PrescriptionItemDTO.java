package com.carebridge.dto;

public class PrescriptionItemDTO {

    private int prescriptionItemId;
    private int prescriptionId;

    private String medicineName;
    private String dosage;
    private String frequency;
    private String duration;
    private String instructions;

    private String createdAt;


    // =====================================================
    // CONSTRUCTOR
    // =====================================================

    public PrescriptionItemDTO() {
    }


    // =====================================================
    // PRESCRIPTION ITEM ID
    // =====================================================

    public int getPrescriptionItemId() {
        return prescriptionItemId;
    }

    public void setPrescriptionItemId(int prescriptionItemId) {
        this.prescriptionItemId = prescriptionItemId;
    }


    // =====================================================
    // PRESCRIPTION ID
    // =====================================================

    public int getPrescriptionId() {
        return prescriptionId;
    }

    public void setPrescriptionId(int prescriptionId) {
        this.prescriptionId = prescriptionId;
    }


    // =====================================================
    // MEDICINE NAME
    // =====================================================

    public String getMedicineName() {
        return medicineName;
    }

    public void setMedicineName(String medicineName) {
        this.medicineName = medicineName;
    }


    // =====================================================
    // DOSAGE
    // =====================================================

    public String getDosage() {
        return dosage;
    }

    public void setDosage(String dosage) {
        this.dosage = dosage;
    }


    // =====================================================
    // FREQUENCY
    // =====================================================

    public String getFrequency() {
        return frequency;
    }

    public void setFrequency(String frequency) {
        this.frequency = frequency;
    }


    // =====================================================
    // DURATION
    // =====================================================

    public String getDuration() {
        return duration;
    }

    public void setDuration(String duration) {
        this.duration = duration;
    }


    // =====================================================
    // INSTRUCTIONS
    // =====================================================

    public String getInstructions() {
        return instructions;
    }

    public void setInstructions(String instructions) {
        this.instructions = instructions;
    }


    // =====================================================
    // CREATED AT
    // =====================================================

    public String getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(String createdAt) {
        this.createdAt = createdAt;
    }
}