; ============================================================================
; Function: sub_FFF55D02
; Address:  0xFFF55D02 - 0xFFF55D2C (size=42 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5522B (sub_FFF5521C) [Code_Near_Call]
;   <- 0xFFF5575A (sub_FFF5575A) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF55E08 (sub_FFF55E08) [Code_Near_Call]
;   -> 0xFFF5BBBF (sub_FFF5BBBF) [Code_Near_Jump]
; ============================================================================

sub_FFF55D02:
  ; XREF IN: 0xFFF5522B(Code_Near_Call), 0xFFF5575A(Code_Near_Jump)
  FFF55D02  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55D08  B0D3              movu.b  2[r5], r3
  FFF55D0A  B05A              movu.b  1[r5], r2
  FFF55D0C  FB12EBF10000      mov.l   #byte_F1EB, r1  ; XREF OUT: 0x0000F1EB:byte_F1EB
  FFF55D12  39F600            bsr.w   sub_FFF55E08  ; XREF OUT: 0xFFF55E08:sub_FFF55E08
  FFF55D15  FB52EBF10000      mov.l   #byte_F1EB, r5  ; XREF OUT: 0x0000F1EB:byte_F1EB
  FFF55D1B  B7D2              movu.b  1Eh[r5], r2
  FFF55D1D  6102              cmp     #0, r2
  FFF55D1F  200C              beq.b   loc_FFF55D2B  ; XREF OUT: 0xFFF55D2B:loc_FFF55D2B
  FFF55D21  FB120AF20000      mov.l   #byte_F20A, r1  ; XREF OUT: 0x0000F20A:byte_F20A
  FFF55D27  04985E00          bra.a   sub_FFF5BBBF  ; XREF OUT: 0xFFF5BBBF:sub_FFF5BBBF
loc_FFF55D2B:
  ; XREF IN: 0xFFF55D1F(Code_Near_Jump)
  FFF55D2B  02                rts
