; ============================================================================
; Function: sub_FFF3B75A
; Address:  0xFFF3B75A - 0xFFF3B7AF (size=85 bytes, chunks=1)
; Callees (8):
;   -> 0xFFF4D14F (sub_FFF4D14F) [Code_Near_Call]
;   -> 0xFFF4D23C (sub_FFF4D23C) [Code_Near_Call]
;   -> 0xFFF535CF (sub_FFF535CF) [Code_Near_Call]
;   -> 0xFFF53EA4 (sub_FFF53EA4) [Code_Near_Call]
;   -> 0xFFF5406F (sub_FFF5406F) [Code_Near_Call]
;   -> 0xFFF53EC5 (sub_FFF53EC5) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B75A:
  ; XREF IN: 0xFFF86D30(Data_Offset)
  FFF3B75A  7EA6              push.l  r6
  FFF3B75C  05F31901          bsr.a   sub_FFF4D14F  ; XREF OUT: 0xFFF4D14F:sub_FFF4D14F
  FFF3B760  6605              mov.l   #0, r5
  FFF3B762  6101              cmp     #0, r1
  FFF3B764  1B                bne.s   loc_FFF3B767  ; XREF OUT: 0xFFF3B767:loc_FFF3B767
  FFF3B765  6615              mov.l   #1, r5
loc_FFF3B767:
  ; XREF IN: 0xFFF3B764(Code_Near_Jump)
  FFF3B767  6621              mov.l   #2, r1
  FFF3B769  EF56              mov.l   r5, r6
  FFF3B76B  05D11A01          bsr.a   sub_FFF4D23C  ; XREF OUT: 0xFFF4D23C:sub_FFF4D23C
  FFF3B76F  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B775  5845              movu.b  [r4], r5
  FFF3B777  6105              cmp     #0, r5
  FFF3B779  210C              bne.b   loc_FFF3B785  ; XREF OUT: 0xFFF3B785:loc_FFF3B785
  FFF3B77B  6613              mov.l   #1, r3
  FFF3B77D  5B62              movu.b  r6, r2
  FFF3B77F  5B11              movu.b  r1, r1
  FFF3B781  054E7E01          bsr.a   sub_FFF535CF  ; XREF OUT: 0xFFF535CF:sub_FFF535CF
loc_FFF3B785:
  ; XREF IN: 0xFFF3B779(Code_Near_Jump)
  FFF3B785  051F8701          bsr.a   sub_FFF53EA4  ; XREF OUT: 0xFFF53EA4:sub_FFF53EA4
  FFF3B789  05E68801          bsr.a   sub_FFF5406F  ; XREF OUT: 0xFFF5406F:sub_FFF5406F
  FFF3B78D  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B793  D351              mov.w   r1, [r5]
  FFF3B795  05308701          bsr.a   sub_FFF53EC5  ; XREF OUT: 0xFFF53EC5:sub_FFF53EC5
  FFF3B799  6011              sub     #1, r1
  FFF3B79B  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B7A1  D341              mov.w   r1, [r4]
  FFF3B7A3  6611              mov.l   #1, r1
  FFF3B7A5  050801FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B7A9  7EB6              pop     r6
  FFF3B7AB  043A3CFD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
