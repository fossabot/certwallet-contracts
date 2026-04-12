// Copyright (c) 2026 Kutra Corporation
// SPDX-License-Identifier: Apache-2.0

module certwallet::types {
    use sui::object::{Self, UID, ID};
    use std::string::String;

    public struct AdminCap has key { id: UID }

    public struct Certificate has key {
        id: UID,
        student_name: String,
        institution: String,
        major: String,
        graduation_date: u64,
        version: u64,
        verified: bool,
    }

    public struct Transcript has store, copy, drop {
        gpa: String,
        honors: bool,
        credits: u64,
    }

    // ====================== Constructor's ======================
    public fun new_admin_cap(ctx: &mut TxContext): AdminCap {
        AdminCap { id: object::new(ctx) }
    }

    public fun new_certificate(
        student_name: String,
        institution: String,
        major: String,
        graduation_date: u64,
        ctx: &mut TxContext
    ): Certificate {
        Certificate {
            id: object::new(ctx),
            student_name,
            institution,
            major,
            graduation_date,
            version: 1,
            verified: false,
        }
    }
}