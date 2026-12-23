; ============================================================================
; Function: isr_default
; Address:  0x11815FE0 - 0x11816000 (size=32 bytes, chunks=1)
; Callers (11):
;   <- 0x1182DC2C (vec_NMI) [Code_Far_Jump]
;   <- 0x1182DC4C (vec_RSVD2) [Code_Far_Jump]
;   <- 0x1182DC6C (vec_RSVD3) [Code_Far_Jump]
;   <- 0x1182DC8C (vec_INT4) [Code_Far_Jump]
;   <- 0x1182DCAC (vec_INT5) [Code_Far_Jump]
;   <- 0x1182DCCC (vec_INT6) [Code_Far_Jump]
;   <- 0x1182DD0C (vec_INT8) [Code_Far_Jump]
;   <- 0x1182DD2C (vec_INT9) [Code_Far_Jump]
;   <- 0x1182DD4C (vec_INT10) [Code_Far_Jump]
;   <- 0x1182DD6C (vec_INT11) [Code_Far_Jump]
;   <- 0x1182DD8C (vec_INT12) [Code_Far_Jump]
; ============================================================================

isr_default:
  ; XREF IN: 0x1182DC2C(Code_Far_Jump), 0x1182DC4C(Code_Far_Jump), 0x1182DC6C(Code_Far_Jump), 0x1182DC8C(Code_Far_Jump), 0x1182DCAC(Code_Far_Jump), 0x1182DCCC(Code_Far_Jump), 0x1182DD0C(Code_Far_Jump), 0x1182DD2C(Code_Far_Jump), ... (+14)
  11815FE0  62030C00                  B       .S2    B3
  11815FE4  00800000                  NOP            5
  11815FE8  00000000                  NOP
  11815FEC  00000000                  NOP
  11815FF0  00000000                  NOP
  11815FF4  00000000                  NOP
  11815FF8  00000000                  NOP
  11815FFC  00000000                  NOP
