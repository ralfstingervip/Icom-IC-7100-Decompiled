; ============================================================================
; Function: sub_FFF2B0F0
; Address:  0xFFF2B0F0 - 0xFFF2B0FD (size=13 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF20734 (sub_FFF2070A) [Code_Near_Call]
;   <- 0xFFF26597 (sub_FFF2652E) [Code_Near_Call]
;   <- 0xFFF27102 (sub_FFF27052) [Code_Near_Call]
;   <- 0xFFF27259 (sub_FFF27237) [Code_Near_Call]
;   <- 0xFFF2A9F5 (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF2AE04 (sub_FFF2ADFE) [Code_Near_Call]
;   <- 0xFFF37C04 (sub_FFF37B83) [Code_Near_Call]
;   <- 0xFFF3A0CF (sub_FFF3A0B5) [Code_Near_Call]
;   <- 0xFFF3A0EF (sub_FFF3A0B5) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2B094 (sub_FFF2B094) [Code_Near_Jump]
; ============================================================================

sub_FFF2B0F0:
  ; XREF IN: 0xFFF20734(Code_Near_Call), 0xFFF26597(Code_Near_Call), 0xFFF27102(Code_Near_Call), 0xFFF27259(Code_Near_Call), 0xFFF2A9F5(Code_Near_Call), 0xFFF2AE04(Code_Near_Call), 0xFFF37C04(Code_Near_Call), 0xFFF3A0CF(Code_Near_Call), ... (+1)
  FFF2B0F0  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2B0F6  5B12              movu.b  r1, r2
  FFF2B0F8  59514C            movu.b  4Ch[r5], r1
  FFF2B0FB  2E99              bra.b   sub_FFF2B094  ; XREF OUT: 0xFFF2B094:sub_FFF2B094
