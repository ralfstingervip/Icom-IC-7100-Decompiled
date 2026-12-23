; ============================================================================
; Function: sub_FFF50991
; Address:  0xFFF50991 - 0xFFF509AB (size=26 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF3B53A (sub_FFF3B52D) [Code_Near_Call]
;   <- 0xFFF3B729 (sub_FFF3B71C) [Code_Near_Call]
;   <- 0xFFF3B7DE (sub_FFF3B7D1) [Code_Near_Call]
;   <- 0xFFF3B8D0 (sub_FFF3B8C3) [Code_Near_Call]
;   <- 0xFFF4CC1B (sub_FFF4CBF0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF518BD (sub_FFF518BD) [Code_Near_Call]
;   -> 0xFFF51A23 (sub_FFF51A23) [Code_Near_Jump]
; ============================================================================

sub_FFF50991:
  ; XREF IN: 0xFFF3B53A(Code_Near_Call), 0xFFF3B729(Code_Near_Call), 0xFFF3B7DE(Code_Near_Call), 0xFFF3B8D0(Code_Near_Call), 0xFFF4CC1B(Code_Near_Call)
  FFF50991  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50997  C741EC            mov.b   r1, 0ECh[r4]
  FFF5099A  39230F            bsr.w   sub_FFF518BD  ; XREF OUT: 0xFFF518BD:sub_FFF518BD
  FFF5099D  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF509A3  C341              mov.b   r1, [r4]
  FFF509A5  3D4100            mov.w   #0, 2[r4]
  FFF509A8  387B10            bra.w   sub_FFF51A23  ; XREF OUT: 0xFFF51A23:sub_FFF51A23
