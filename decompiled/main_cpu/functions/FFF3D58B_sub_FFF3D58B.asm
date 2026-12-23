; ============================================================================
; Function: sub_FFF3D58B
; Address:  0xFFF3D58B - 0xFFF3D613 (size=136 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3D6A1 (sub_FFF3D613) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4DCA1 (sub_FFF4DCA1) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF6631E (sub_FFF6631E) [Code_Near_Call]
; ============================================================================

sub_FFF3D58B:
  ; XREF IN: 0xFFF3D6A1(Code_Near_Call)
  FFF3D58B  7EA6              push.l  r6
  FFF3D58D  05140701          bsr.a   sub_FFF4DCA1  ; XREF OUT: 0xFFF4DCA1:sub_FFF4DCA1
  FFF3D591  6181              cmp     #8, r1
  FFF3D593  2174              bne.b   loc_FFF3D607  ; XREF OUT: 0xFFF3D607:loc_FFF3D607
  FFF3D595  054198FF          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF3D599  6101              cmp     #0, r1
  FFF3D59B  2152              bne.b   loc_FFF3D5ED  ; XREF OUT: 0xFFF3D5ED:loc_FFF3D5ED
  FFF3D59D  FB622FD90000      mov.l   #byte_D92F, r6  ; XREF OUT: 0x0000D92F:byte_D92F
  FFF3D5A3  B06D              movu.b  1[r6], r5
  FFF3D5A5  6105              cmp     #0, r5
  FFF3D5A7  2118              bne.b   loc_FFF3D5BF  ; XREF OUT: 0xFFF3D5BF:loc_FFF3D5BF
  FFF3D5A9  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF3D5AF  F454              btst    #4, [r5].b
  FFF3D5B1  200E              beq.b   loc_FFF3D5BF  ; XREF OUT: 0xFFF3D5BF:loc_FFF3D5BF
  FFF3D5B3  056B8D02          bsr.a   sub_FFF6631E  ; XREF OUT: 0xFFF6631E:sub_FFF6631E
  FFF3D5B7  6101              cmp     #0, r1
  FFF3D5B9  16                beq.s   loc_FFF3D5BF  ; XREF OUT: 0xFFF3D5BF:loc_FFF3D5BF
  FFF3D5BA  3C6101            mov.b   #1, 1[r6]
  FFF3D5BD  2E1E              bra.b   loc_FFF3D5DB  ; XREF OUT: 0xFFF3D5DB:loc_FFF3D5DB
loc_FFF3D5BF:
  ; XREF IN: 0xFFF3D5A7(Code_Near_Jump), 0xFFF3D5B1(Code_Near_Jump), 0xFFF3D5B9(Code_Near_Jump)
  FFF3D5BF  B06D              movu.b  1[r6], r5
  FFF3D5C1  6105              cmp     #0, r5
  FFF3D5C3  204D              beq.b   loc_FFF3D610  ; XREF OUT: 0xFFF3D610:loc_FFF3D610
  FFF3D5C5  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF3D5CB  F454              btst    #4, [r5].b
  FFF3D5CD  2013              beq.b   loc_FFF3D5E0  ; XREF OUT: 0xFFF3D5E0:loc_FFF3D5E0
  FFF3D5CF  B0E5              movu.b  2[r6], r5
  FFF3D5D1  6105              cmp     #0, r5
  FFF3D5D3  18                bne.s   loc_FFF3D5DB  ; XREF OUT: 0xFFF3D5DB:loc_FFF3D5DB
  FFF3D5D4  054A8D02          bsr.a   sub_FFF6631E  ; XREF OUT: 0xFFF6631E:sub_FFF6631E
  FFF3D5D8  6101              cmp     #0, r1
  FFF3D5DA  16                beq.s   loc_FFF3D5E0  ; XREF OUT: 0xFFF3D5E0:loc_FFF3D5E0
loc_FFF3D5DB:
  ; XREF IN: 0xFFF3D5BD(Code_Near_Jump), 0xFFF3D5D3(Code_Near_Jump)
  FFF3D5DB  3C6201            mov.b   #1, 2[r6]
  FFF3D5DE  2E1D              bra.b   loc_FFF3D5FB  ; XREF OUT: 0xFFF3D5FB:loc_FFF3D5FB
loc_FFF3D5E0:
  ; XREF IN: 0xFFF3D5CD(Code_Near_Jump), 0xFFF3D5DA(Code_Near_Jump)
  FFF3D5E0  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF3D5E6  3C6200            mov.b   #0, 2[r6]
  FFF3D5E9  F457              btst    #7, [r5].b
  FFF3D5EB  2110              bne.b   loc_FFF3D5FB  ; XREF OUT: 0xFFF3D5FB:loc_FFF3D5FB
loc_FFF3D5ED:
  ; XREF IN: 0xFFF3D59B(Code_Near_Jump)
  FFF3D5ED  FB3276DA0000      mov.l   #byte_DA76, r3  ; XREF OUT: 0x0000DA76:byte_DA76
  FFF3D5F3  5835              movu.b  [r3], r5
  FFF3D5F5  6105              cmp     #0, r5
  FFF3D5F7  2010              beq.b   loc_FFF3D607  ; XREF OUT: 0xFFF3D607:loc_FFF3D607
  FFF3D5F9  2E17              bra.b   loc_FFF3D610  ; XREF OUT: 0xFFF3D610:loc_FFF3D610
loc_FFF3D5FB:
  ; XREF IN: 0xFFF3D5DE(Code_Near_Jump), 0xFFF3D5EB(Code_Near_Jump)
  FFF3D5FB  FB3276DA0000      mov.l   #byte_DA76, r3  ; XREF OUT: 0x0000DA76:byte_DA76
  FFF3D601  F83432            mov.b   #32h, [r3] ; '2'
  FFF3D604  3F6601            rtsd    #4, r6-r6
loc_FFF3D607:
  ; XREF IN: 0xFFF3D593(Code_Near_Jump), 0xFFF3D5F7(Code_Near_Jump)
  FFF3D607  FB622FD90000      mov.l   #byte_D92F, r6  ; XREF OUT: 0x0000D92F:byte_D92F
  FFF3D60D  3C6100            mov.b   #0, 1[r6]
loc_FFF3D610:
  ; XREF IN: 0xFFF3D5C3(Code_Near_Jump), 0xFFF3D5F9(Code_Near_Jump)
  FFF3D610  3F6601            rtsd    #4, r6-r6
