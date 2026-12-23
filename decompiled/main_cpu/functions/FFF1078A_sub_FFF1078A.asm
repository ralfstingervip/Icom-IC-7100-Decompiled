; ============================================================================
; Function: sub_FFF1078A
; Address:  0xFFF1078A - 0xFFF107BA (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F87A (sub_FFF0F85A) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
; ============================================================================

sub_FFF1078A:
  ; XREF IN: 0xFFF0F87A(Code_Near_Call)
  FFF1078A  7EA6              push.l  r6
  FFF1078C  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF10792  B94D              movu.w  0Ah[r4], r5
  FFF10794  6606              mov.l   #0, r6
  FFF10796  6165              cmp     #6, r5
  FFF10798  211D              bne.b   loc_FFF107B5  ; XREF OUT: 0xFFF107B5:loc_FFF107B5
  FFF1079A  6671              mov.l   #7, r1
  FFF1079C  391A06            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF1079F  391A06            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF107A2  394C06            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF107A5  6616              mov.l   #1, r6
  FFF107A7  6101              cmp     #0, r1
  FFF107A9  200C              beq.b   loc_FFF107B5  ; XREF OUT: 0xFFF107B5:loc_FFF107B5
  FFF107AB  05C4B702          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF107AF  6621              mov.l   #2, r1
  FFF107B1  051F54FF          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF107B5:
  ; XREF IN: 0xFFF10798(Code_Near_Jump), 0xFFF107A9(Code_Near_Jump)
  FFF107B5  EF61              mov.l   r6, r1
  FFF107B7  3F6601            rtsd    #4, r6-r6
