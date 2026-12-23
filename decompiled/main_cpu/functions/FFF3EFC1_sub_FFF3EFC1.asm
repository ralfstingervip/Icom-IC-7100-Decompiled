; ============================================================================
; Function: sub_FFF3EFC1
; Address:  0xFFF3EFC1 - 0xFFF3EFEA (size=48 bytes, chunks=2)
; Callers (8):
;   <- 0xFFF3F05C (sub_FFF3EFFB) [Code_Near_Call]
;   <- 0xFFF3F16C (sub_FFF3F0DB) [Code_Near_Call]
;   <- 0xFFF4CB0E (sub_FFF4CAF6) [Code_Near_Call]
;   <- 0xFFF4CBA7 (sub_FFF4CB7D) [Code_Near_Call]
;   <- 0xFFF4D05B (sub_FFF4D040) [Code_Near_Call]
;   <- 0xFFF4D091 (sub_FFF4D069) [Code_Near_Call]
;   <- 0xFFF4D0C5 (sub_FFF4D0A0) [Code_Near_Call]
;   <- 0xFFF4DB9A (sub_FFF4DB72) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF3EA31 (sub_FFF3EA31) [Code_Near_Call]
;   -> 0xFFF3EF3B (sub_FFF3EF3B) [Code_Near_Jump]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF4C9E8 (sub_FFF4C9E8) [Code_Near_Call]
;   -> 0xFFF3D9C6 (sub_FFF3D9C6) [Code_Near_Call]
;   -> 0xFFF06ECA (sub_FFF06ECA) [Code_Near_Call]
;   -> 0xFFF06F11 (sub_FFF06F11) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF3EFC1..0xFFF3EFEA ---
sub_FFF3EFC1:
  ; XREF IN: 0xFFF3F05C(Code_Near_Call), 0xFFF3F16C(Code_Near_Call), 0xFFF4CB0E(Code_Near_Call), 0xFFF4CBA7(Code_Near_Call), 0xFFF4D05B(Code_Near_Call), 0xFFF4D091(Code_Near_Call), 0xFFF4D0C5(Code_Near_Call), 0xFFF4DB9A(Code_Near_Call)
  FFF3EFC1  3973F9            bsr.w   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF3EFC4  0524DA00          bsr.a   sub_FFF4C9E8  ; XREF OUT: 0xFFF4C9E8:sub_FFF4C9E8
  FFF3EFC8  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3EFCE  F04F              bclr    #7, [r4].b
  FFF3EFD0  59454A            movu.b  4Ah[r4], r5
  FFF3EFD3  F04E              bclr    #6, [r4].b
  FFF3EFD5  75251F            and     #1Fh, r5
  FFF3EFD8  C7454A            mov.b   r5, 4Ah[r4]
  FFF3EFDB  05EBE9FF          bsr.a   sub_FFF3D9C6  ; XREF OUT: 0xFFF3D9C6:sub_FFF3D9C6
  FFF3EFDF  05EB7EFC          bsr.a   sub_FFF06ECA  ; XREF OUT: 0xFFF06ECA:sub_FFF06ECA
  FFF3EFE3  052E7FFC          bsr.a   sub_FFF06F11  ; XREF OUT: 0xFFF06F11:sub_FFF06F11
  FFF3EFE7  381BFF            bra.w   loc_FFF3EF02  ; XREF OUT: 0xFFF3EF02:loc_FFF3EF02
; --- Chunk 0xFFF3EF02..0xFFF3EF09 ---
loc_FFF3EF02:
  ; XREF IN: 0xFFF3EFE7(Code_Near_Jump)
  FFF3EF02  392FFB            bsr.w   sub_FFF3EA31  ; XREF OUT: 0xFFF3EA31:sub_FFF3EA31
  FFF3EF05  6611              mov.l   #1, r1
  FFF3EF07  2E34              bra.b   sub_FFF3EF3B  ; XREF OUT: 0xFFF3EF3B:sub_FFF3EF3B
