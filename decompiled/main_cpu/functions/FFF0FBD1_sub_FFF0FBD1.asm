; ============================================================================
; Function: sub_FFF0FBD1
; Address:  0xFFF0FBD1 - 0xFFF0FBFC (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F788 (sub_FFF0F487) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
; ============================================================================

sub_FFF0FBD1:
  ; XREF IN: 0xFFF0F788(Code_Near_Call)
  FFF0FBD1  6671              mov.l   #7, r1
  FFF0FBD3  39E311            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0FBD6  39E311            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF0FBD9  391512            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF0FBDC  6101              cmp     #0, r1
  FFF0FBDE  201D              beq.b   loc_FFF0FBFB  ; XREF OUT: 0xFFF0FBFB:loc_FFF0FBFB
  FFF0FBE0  FB425D8D0000      mov.l   #byte_8D5D, r4  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0FBE6  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0FBEC  F447              btst    #7, [r4].b
  FFF0FBEE  FCF15231          bmgeu   #4, 31h[r5].b
  FFF0FBF2  FB42C0D50000      mov.l   #byte_D5C0, r4  ; XREF OUT: 0x0000D5C0:byte_D5C0
  FFF0FBF8  F84401            mov.b   #1, [r4]
loc_FFF0FBFB:
  ; XREF IN: 0xFFF0FBDE(Code_Near_Jump)
  FFF0FBFB  02                rts
