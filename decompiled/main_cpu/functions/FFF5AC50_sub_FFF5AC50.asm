; ============================================================================
; Function: sub_FFF5AC50
; Address:  0xFFF5AC50 - 0xFFF5AC75 (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF57F58 (sub_FFF57EA9) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4F916 (sub_FFF4F916) [Code_Near_Call]
;   -> 0xFFF4F8EB (sub_FFF4F8EB) [Code_Near_Jump]
; ============================================================================

sub_FFF5AC50:
  ; XREF IN: 0xFFF57F58(Code_Near_Call)
  FFF5AC50  FB42A1FB0000      mov.l   #byte_FBA1, r4  ; XREF OUT: 0x0000FBA1:byte_FBA1
  FFF5AC56  5845              movu.b  [r4], r5
  FFF5AC58  6105              cmp     #0, r5
  FFF5AC5A  10                beq.s   loc_FFF5AC62  ; XREF OUT: 0xFFF5AC62:loc_FFF5AC62
  FFF5AC5B  F84400            mov.b   #0, [r4]
  FFF5AC5E  05B84CFF          bsr.a   sub_FFF4F916  ; XREF OUT: 0xFFF4F916:sub_FFF4F916
loc_FFF5AC62:
  ; XREF IN: 0xFFF5AC5A(Code_Near_Jump)
  FFF5AC62  FB42A1FB0000      mov.l   #byte_FBA1, r4  ; XREF OUT: 0x0000FBA1:byte_FBA1
  FFF5AC68  B04D              movu.b  1[r4], r5
  FFF5AC6A  6105              cmp     #0, r5
  FFF5AC6C  10                beq.s   loc_FFF5AC74  ; XREF OUT: 0xFFF5AC74:loc_FFF5AC74
  FFF5AC6D  3C4100            mov.b   #0, 1[r4]
  FFF5AC70  047B4CFF          bra.a   sub_FFF4F8EB  ; XREF OUT: 0xFFF4F8EB:sub_FFF4F8EB
loc_FFF5AC74:
  ; XREF IN: 0xFFF5AC6C(Code_Near_Jump)
  FFF5AC74  02                rts
