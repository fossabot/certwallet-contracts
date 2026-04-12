// Copyright (c) 2026 Kutra Corporation
// SPDX-License-Identifier: Apache-2.0

module certwallet::errors {
    const ENotAuthorized: u64 = 0;
    const EAlreadyIssued: u64 = 1;
    const ECertificateNotFound: u64 = 2;

    public fun not_authorized(): u64 { ENotAuthorized }
    public fun already_issued(): u64 { EAlreadyIssued }
    public fun certificate_not_found(): u64 { ECertificateNotFound }
}