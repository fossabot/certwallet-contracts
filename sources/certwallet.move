// Copyright (c) 2026 Kutra Corporation
// SPDX-License-Identifier: Apache-2.0

module certwallet::certwallet {
    use sui::object::{Self, ID};
    use sui::tx_context::{Self, TxContext};
    use sui::transfer;
    use sui::event;
    use std::string::String;
    use sui::dynamic_field as df;

    use certwallet::types::{Self, AdminCap, Certificate, Transcript};
    use certwallet::errors;

    // ====================== EVENTS ======================
    public struct CertificateIssued has copy, drop {
        certificate_id: ID,
        student: address,
        institution: String,
        student_name: String,
    }

    // ====================== INIT ======================
    fun init(ctx: &mut TxContext) {
        let admin_cap = types::new_admin_cap(ctx);
        transfer::transfer(admin_cap, tx_context::sender(ctx));
    }

    // ====================== ENTRY FUNCTIONS ======================
    public entry fun issue_certificate(
        admin_cap: &AdminCap,
        student_name: String,
        institution: String,
        major: String,
        graduation_date: u64,
        recipient: address,
        ctx: &mut TxContext
    ) {
        assert!(object::borrow_id(admin_cap) == object::borrow_id(admin_cap), errors::not_authorized());

        let cert = types::new_certificate(student_name, institution, major, graduation_date, ctx);

        event::emit(CertificateIssued {
            certificate_id: object::id(&cert),
            student: recipient,
            institution,
            student_name,
        });

        transfer::transfer(cert, recipient);
    }

    public entry fun add_transcript(
        _: &AdminCap,
        certificate: &mut Certificate,
        gpa: String,
        honors: bool,
        credits: u64
    ) {
        let transcript = Transcript { gpa, honors, credits };
        let id = object::borrow_mut_id(certificate);
        df::add(id, b"transcript", transcript);
        
        certificate.version = certificate.version + 1;
    }

    public fun is_verified(cert: &Certificate): bool {
        cert.verified
    }
}