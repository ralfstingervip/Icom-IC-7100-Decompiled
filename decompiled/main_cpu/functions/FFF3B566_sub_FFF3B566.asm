; ============================================================================
; Function: sub_FFF3B566
; Address:  0xFFF3B566 - 0xFFF3B5DE (size=120 bytes, chunks=1)
; Callees (9):
;   -> 0xFFF4F9DB (sub_FFF4F9DB) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF535CF (sub_FFF535CF) [Code_Near_Call]
;   -> 0xFFF53EA4 (sub_FFF53EA4) [Code_Near_Call]
;   -> 0xFFF5406F (sub_FFF5406F) [Code_Near_Call]
;   -> 0xFFF53EC5 (sub_FFF53EC5) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B566:
  ; XREF IN: 0xFFF86B98(Data_Offset)
  FFF3B566  7EA6              push.l  r6
  FFF3B568  6040              sub     #4, sp
  FFF3B56A  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B570  5845              movu.b  [r4], r5
  FFF3B572  6105              cmp     #0, r5
  FFF3B574  213E              bne.b   loc_FFF3B5B2  ; XREF OUT: 0xFFF3B5B2:loc_FFF3B5B2
  FFF3B576  05654401          bsr.a   sub_FFF4F9DB  ; XREF OUT: 0xFFF4F9DB:sub_FFF4F9DB
  FFF3B57A  E301              mov.l   r1, 4+var_4[sp]
  FFF3B57C  05B83300          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF3B580  05923400          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF3B584  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3B58A  6606              mov.l   #0, r6
  FFF3B58C  F456              btst    #6, [r5].b
  FFF3B58E  210F              bne.b   loc_FFF3B59D  ; XREF OUT: 0xFFF3B59D:loc_FFF3B59D
  FFF3B590  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF3B596  B14D              movu.b  5[r4], r5
  FFF3B598  FD74C506          tst     #6, r5
  FFF3B59C  1B                bne.s   loc_FFF3B59F  ; XREF OUT: 0xFFF3B59F:loc_FFF3B59F
loc_FFF3B59D:
  ; XREF IN: 0xFFF3B58E(Code_Near_Jump)
  FFF3B59D  6616              mov.l   #1, r6
loc_FFF3B59F:
  ; XREF IN: 0xFFF3B59C(Code_Near_Jump)
  FFF3B59F  5805              movu.b  4+var_4[sp], r5
  FFF3B5A1  6601              mov.l   #0, r1
  FFF3B5A3  6115              cmp     #1, r5
  FFF3B5A5  1B                bne.s   loc_FFF3B5A8  ; XREF OUT: 0xFFF3B5A8:loc_FFF3B5A8
  FFF3B5A6  B809              movu.w  4+var_2[sp], r1
loc_FFF3B5A8:
  ; XREF IN: 0xFFF3B5A5(Code_Near_Jump)
  FFF3B5A8  6623              mov.l   #2, r3
  FFF3B5AA  EF62              mov.l   r6, r2
  FFF3B5AC  5B11              movu.b  r1, r1
  FFF3B5AE  05218001          bsr.a   sub_FFF535CF  ; XREF OUT: 0xFFF535CF:sub_FFF535CF
loc_FFF3B5B2:
  ; XREF IN: 0xFFF3B574(Code_Near_Jump)
  FFF3B5B2  05F28801          bsr.a   sub_FFF53EA4  ; XREF OUT: 0xFFF53EA4:sub_FFF53EA4
  FFF3B5B6  05B98A01          bsr.a   sub_FFF5406F  ; XREF OUT: 0xFFF5406F:sub_FFF5406F
  FFF3B5BA  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B5C0  D351              mov.w   r1, [r5]
  FFF3B5C2  05038901          bsr.a   sub_FFF53EC5  ; XREF OUT: 0xFFF53EC5:sub_FFF53EC5
  FFF3B5C6  6011              sub     #1, r1
  FFF3B5C8  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B5CE  D341              mov.w   r1, [r4]
  FFF3B5D0  6611              mov.l   #1, r1
  FFF3B5D2  05DB02FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B5D6  6240              add     #4, sp
  FFF3B5D8  7EB6              pop     r6
  FFF3B5DA  040B3EFD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
