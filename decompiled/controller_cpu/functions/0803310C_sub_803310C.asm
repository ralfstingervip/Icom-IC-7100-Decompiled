; ============================================================================
; Function: sub_803310C
; Address:  0x0803310C - 0x08033112 (size=6 bytes, chunks=1)
; Callers (9):
;   <- 0x080311CE (sub_80311C4) [Code_Near_Call]
;   <- 0x08031BB0 (sub_8031BA6) [Code_Near_Call]
;   <- 0x08042AC8 (sub_8042950) [Code_Near_Call]
;   <- 0x08042B10 (sub_8042950) [Code_Near_Call]
;   <- 0x08042D00 (sub_8042B58) [Code_Near_Call]
;   <- 0x08044E12 (sub_8044E0C) [Code_Near_Call]
;   <- 0x08044E1A (sub_8044E0C) [Code_Near_Call]
;   <- 0x08044E22 (sub_8044E0C) [Code_Near_Call]
;   <- 0x0806479C (sub_8064790) [Code_Near_Call]
; Callees (1):
;   -> 0x08040B54 (sub_8040B54) [Code_Near_Jump]
; ============================================================================

sub_803310C:
  ; XREF IN: 0x080311CE(Code_Near_Call), 0x08031BB0(Code_Near_Call), 0x08042AC8(Code_Near_Call), 0x08042B10(Code_Near_Call), 0x08042D00(Code_Near_Call), 0x08044E12(Code_Near_Call), 0x08044E1A(Code_Near_Call), 0x08044E22(Code_Near_Call), ... (+1)
  0803310C  0022              MOVS    R2, #0
  0803310E  0DF021BD          B.W     sub_8040B54  ; XREF OUT: 0x08040B54:sub_8040B54
