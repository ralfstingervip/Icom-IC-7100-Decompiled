; ============================================================================
; Function: sub_FFF0FBFC
; Address:  0xFFF0FBFC - 0xFFF0FC3C (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F6D5 (sub_FFF0F487) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Jump]
; ============================================================================

sub_FFF0FBFC:
  ; XREF IN: 0xFFF0F6D5(Code_Near_Call)
  FFF0FBFC  6671              mov.l   #7, r1
  FFF0FBFE  39B811            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0FC01  39B811            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF0FC04  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF0FC0A  F456              btst    #6, [r5].b
  FFF0FC0C  212F              bne.b   loc_FFF0FC3B  ; XREF OUT: 0xFFF0FC3B:loc_FFF0FC3B
  FFF0FC0E  39E011            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF0FC11  6101              cmp     #0, r1
  FFF0FC13  2028              beq.b   loc_FFF0FC3B  ; XREF OUT: 0xFFF0FC3B:loc_FFF0FC3B
  FFF0FC15  05202100          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF0FC19  6101              cmp     #0, r1
  FFF0FC1B  15                beq.s   loc_FFF0FC20  ; XREF OUT: 0xFFF0FC20:loc_FFF0FC20
  FFF0FC1C  041F1E00          bra.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
loc_FFF0FC20:
  ; XREF IN: 0xFFF0FC1B(Code_Near_Jump)
  FFF0FC20  FB425D8D0000      mov.l   #byte_8D5D, r4  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0FC26  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0FC2C  F447              btst    #7, [r4].b
  FFF0FC2E  FCED5231          bmgeu   #3, 31h[r5].b
  FFF0FC32  FB42C0D50000      mov.l   #byte_D5C0, r4  ; XREF OUT: 0x0000D5C0:byte_D5C0
  FFF0FC38  F84401            mov.b   #1, [r4]
loc_FFF0FC3B:
  ; XREF IN: 0xFFF0FC0C(Code_Near_Jump), 0xFFF0FC13(Code_Near_Jump)
  FFF0FC3B  02                rts
