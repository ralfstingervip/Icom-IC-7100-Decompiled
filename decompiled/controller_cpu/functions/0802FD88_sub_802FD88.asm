; ============================================================================
; Function: sub_802FD88
; Address:  0x0802FD88 - 0x0802FD98 (size=16 bytes, chunks=1)
; Callers (72):
;   <- 0x0803626E (sub_8036142) [Code_Near_Call]
;   <- 0x0803680A (sub_8036142) [Code_Near_Call]
;   <- 0x08036AEE (sub_8036142) [Code_Near_Call]
;   <- 0x08036B94 (sub_8036142) [Code_Near_Call]
;   <- 0x08036CA0 (sub_8036142) [Code_Near_Call]
;   <- 0x08036D28 (sub_8036142) [Code_Near_Call]
;   <- 0x08036D82 (sub_8036142) [Code_Near_Call]
;   <- 0x08036DF0 (sub_8036142) [Code_Near_Call]
;   <- 0x08036E48 (sub_8036142) [Code_Near_Call]
;   <- 0x08036E72 (sub_8036142) [Code_Near_Call]
;   <- 0x08036EA2 (sub_8036142) [Code_Near_Call]
;   <- 0x08036ECE (sub_8036142) [Code_Near_Call]
;   <- 0x08036F2A (sub_8036142) [Code_Near_Call]
;   <- 0x08036F62 (sub_8036142) [Code_Near_Call]
;   <- 0x08036F9A (sub_8036142) [Code_Near_Call]
;   <- 0x08037048 (sub_8036142) [Code_Near_Call]
;   <- 0x080371A6 (sub_8036142) [Code_Near_Call]
;   <- 0x08037208 (sub_8036142) [Code_Near_Call]
;   <- 0x08037254 (sub_8036142) [Code_Near_Call]
;   <- 0x0803729A (sub_8036142) [Code_Near_Call]
;   <- 0x080372E6 (sub_8036142) [Code_Near_Call]
;   <- 0x08039B54 (sub_8036142) [Code_Near_Call]
;   <- 0x08039F8E (sub_8039EB0) [Code_Near_Call]
;   <- 0x0803A226 (sub_803A12C) [Code_Near_Call]
;   <- 0x0803A242 (sub_803A12C) [Code_Near_Call]
;   <- 0x0803A34C (sub_803A2E0) [Code_Near_Call]
;   <- 0x0803A3A0 (sub_803A2E0) [Code_Near_Call]
;   <- 0x0803A3BE (sub_803A2E0) [Code_Near_Call]
;   <- 0x0803A3F4 (sub_803A2E0) [Code_Near_Call]
;   <- 0x0803A41E (sub_803A2E0) [Code_Near_Call]
;   <- 0x0803A602 (sub_803A5D4) [Code_Near_Call]
;   <- 0x0803A622 (sub_803A5D4) [Code_Near_Call]
;   <- 0x0803A692 (sub_803A65E) [Code_Near_Call]
;   <- 0x0803A6B6 (sub_803A65E) [Code_Near_Call]
;   <- 0x0803A7A6 (sub_803A76A) [Code_Near_Call]
;   <- 0x0803A93E (sub_803A8E2) [Code_Near_Call]
;   <- 0x0803C92A (sub_803C850) [Code_Near_Call]
;   <- 0x0803C95E (sub_803C850) [Code_Near_Call]
;   <- 0x0803E0E8 (sub_803DFB6) [Code_Near_Call]
;   <- 0x0803E3B0 (sub_803E360) [Code_Near_Call]
;   <- 0x0803E418 (sub_803E360) [Code_Near_Call]
;   <- 0x0803E754 (sub_803E6F2) [Code_Near_Call]
;   <- 0x0803E782 (sub_803E6F2) [Code_Near_Call]
;   <- 0x0803E854 (sub_803E6F2) [Code_Near_Call]
;   <- 0x0803E880 (sub_803E6F2) [Code_Near_Call]
;   <- 0x0803E99A (sub_803E930) [Code_Near_Call]
;   <- 0x0803E9C8 (sub_803E930) [Code_Near_Call]
;   <- 0x0803EA9A (sub_803E930) [Code_Near_Call]
;   <- 0x0803EAC6 (sub_803E930) [Code_Near_Call]
;   <- 0x080416C4 (sub_8041510) [Code_Near_Call]
;   ... (22 more callers)
; Callees (1):
;   -> 0x0802FD98 (sub_802FD98) [Code_Near_Call]
; ============================================================================

sub_802FD88:
  ; XREF IN: 0x0803626E(Code_Near_Call), 0x0803680A(Code_Near_Call), 0x08036AEE(Code_Near_Call), 0x08036B94(Code_Near_Call), 0x08036CA0(Code_Near_Call), 0x08036D28(Code_Near_Call), 0x08036D82(Code_Near_Call), 0x08036DF0(Code_Near_Call), ... (+64)
  0802FD88  1CB5              PUSH    {R2-R4,LR}
  0802FD8A  049C              LDR     R4, [SP,#0x10+arg_0]
  0802FD8C  0194              STR     R4, [SP,#0x10+var_C]
  0802FD8E  0093              STR     R3, [SP,#0x10+var_10]
  0802FD90  0023              MOVS    R3, #0
  0802FD92  00F001F8          BL      sub_802FD98  ; XREF OUT: 0x0802FD98:sub_802FD98
  0802FD96  16BD              POP     {R1,R2,R4,PC}
