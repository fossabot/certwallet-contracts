// Copyright (c) 2026 Kutra Corporation
// SPDX-License-Identifier: Apache-2.0

module certwallet::types {
    use std::string::String;

    public struct AdminCap has key, store { id: UID }

    public struct Certificate has key {
        id: UID,
        student_name: String,
        institution: String,
        major: String,
        graduation_date: u64,
        verified: bool,
        version: u64,
    }

    public struct Transcript has store, copy, drop {
        gpa: String,
        honors: bool,
        credits: u64
    }

    // --- Constructor & Logic ---

    public fun new_transcript_manual(gpa: String, honors: bool, credits: u64): Transcript {
        Transcript { gpa, honors, credits }
    }

    public fun create_and_transfer_admin(ctx: &mut TxContext, recipient: address) {
        transfer::public_transfer(AdminCap { id: object::new(ctx) }, recipient);
    }

    public fun create_and_transfer_cert(
        name: String, school: String, major: String, date: u64, recipient: address, ctx: &mut TxContext
    ) {
        let cert = Certificate {
            id: object::new(ctx),
            student_name: name,
            institution: school,
            major: major,
            graduation_date: date,
            verified: false,
            version: 1,
        };
        transfer::transfer(cert, recipient);
    }

    public fun borrow_uid_mut(cert: &mut Certificate): &mut UID {
        &mut cert.id
    }

    public fun increment_version(cert: &mut Certificate) {
        cert.version = cert.version + 1;
    }
}