; ============================================================================
; Function: sub_FFF1F38B
; Address:  0xFFF1F38B - 0xFFF1F3A9 (size=30 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF12B0A (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF25C28 (sub_FFF25C17) [Code_Near_Call]
;   <- 0xFFF37DE7 (sub_FFF37DE7) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
; ============================================================================

sub_FFF1F38B:
  ; XREF IN: 0xFFF12B0A(Code_Near_Call), 0xFFF25C28(Code_Near_Call), 0xFFF37DE7(Code_Near_Jump)
  FFF1F38B  7EA6              push.l  r6
  FFF1F38D  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F393  F55401            btst    #4, 1[r5].b
  FFF1F396  FCDB52            scgeu.l r5
  FFF1F399  EF56              mov.l   r5, r6
  FFF1F39B  050F4202          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF1F39F  6101              cmp     #0, r1
  FFF1F3A1  13                beq.s   loc_FFF1F3A4  ; XREF OUT: 0xFFF1F3A4:loc_FFF1F3A4
  FFF1F3A2  6606              mov.l   #0, r6
loc_FFF1F3A4:
  ; XREF IN: 0xFFF1F3A1(Code_Near_Jump)
  FFF1F3A4  5B61              movu.b  r6, r1
  FFF1F3A6  3F6601            rtsd    #4, r6-r6
