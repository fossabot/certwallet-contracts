// Copyright (c) 2026 Kutra Corporation
// SPDX-License-Identifier: Apache-2.0

module certwallet::certwallet {
    use std::string::String;
    use sui::dynamic_field as df;
    use certwallet::types::{Self, AdminCap, Certificate};

    fun init(ctx: &mut TxContext) {
        let sender_addr = tx_context::sender(ctx);
        types::create_and_transfer_admin(ctx, sender_addr);
    }

    public entry fun issue_certificate(
        _: &AdminCap,
        name: String, 
        school: String, 
        major: String, 
        date: u64, 
        recipient: address, 
        ctx: &mut TxContext
    ) {
        types::create_and_transfer_cert(name, school, major, date, recipient, ctx);
    }

    public entry fun add_transcript(
        _: &AdminCap,
        certificate: &mut Certificate,
        gpa: String,
        honors: bool,
        credits: u64,
    ) {
        let transcript = types::new_transcript_manual(gpa, honors, credits);
        let cert_uid = types::borrow_uid_mut(certificate);
        df::add(cert_uid, b"transcript", transcript);
        types::increment_version(certificate);
    }
}