; ============================================================================
; Function: sub_FFF4C6B3
; Address:  0xFFF4C6B3 - 0xFFF4C749 (size=150 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28E3F (sub_FFF28C7C) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
;   -> 0xFFF4D15F (sub_FFF4D15F) [Code_Near_Call]
;   -> 0xFFF4D16E (sub_FFF4D16E) [Code_Near_Call]
;   -> 0xFFF4C771 (sub_FFF4C771) [Code_Near_Call]
;   -> 0xFFF3B83D (sub_FFF3B80F) [Code_Near_Call]
;   -> 0xFFF24F2D (sub_FFF24F2D) [Code_Near_Call]
; ============================================================================

sub_FFF4C6B3:
  ; XREF IN: 0xFFF28E3F(Code_Near_Call)
  FFF4C6B3  7EA6              push.l  r6
  FFF4C6B5  FB62243B0000      mov.l   #byte_3B24, r6  ; XREF OUT: 0x00003B24:byte_3B24
  FFF4C6BB  B165              movu.b  4[r6], r5
  FFF4C6BD  6105              cmp     #0, r5
  FFF4C6BF  205C              beq.b   loc_FFF4C71B  ; XREF OUT: 0xFFF4C71B:loc_FFF4C71B
  FFF4C6C1  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4C6C7  B93D              movu.w  0Ah[r3], r5
  FFF4C6C9  75559E            cmp     #-62h, r5
  FFF4C6CC  2127              bne.b   loc_FFF4C6F3  ; XREF OUT: 0xFFF4C6F3:loc_FFF4C6F3
  FFF4C6CE  05F247FC          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF4C6D2  6101              cmp     #0, r1
  FFF4C6D4  211F              bne.b   loc_FFF4C6F3  ; XREF OUT: 0xFFF4C6F3:loc_FFF4C6F3
  FFF4C6D6  FB42FAAE0000      mov.l   #byte_AEFA, r4  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF4C6DC  5845              movu.b  [r4], r5
  FFF4C6DE  6105              cmp     #0, r5
  FFF4C6E0  2113              bne.b   loc_FFF4C6F3  ; XREF OUT: 0xFFF4C6F3:loc_FFF4C6F3
  FFF4C6E2  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF4C6E8  F84409            mov.b   #9, [r4]
  FFF4C6EB  6602              mov.l   #0, r2
  FFF4C6ED  6651              mov.l   #5, r1
  FFF4C6EF  05F087FD          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
loc_FFF4C6F3:
  ; XREF IN: 0xFFF4C6CC(Code_Near_Jump), 0xFFF4C6D4(Code_Near_Jump), 0xFFF4C6E0(Code_Near_Jump)
  FFF4C6F3  056C0A00          bsr.a   sub_FFF4D15F  ; XREF OUT: 0xFFF4D15F:sub_FFF4D15F
  FFF4C6F7  6101              cmp     #0, r1
  FFF4C6F9  201C              beq.b   loc_FFF4C715  ; XREF OUT: 0xFFF4C715:loc_FFF4C715
  FFF4C6FB  3C6400            mov.b   #0, 4[r6]
  FFF4C6FE  05700A00          bsr.a   sub_FFF4D16E  ; XREF OUT: 0xFFF4D16E:sub_FFF4D16E
  FFF4C702  9069              mov.w   r1, 2[r6]
  FFF4C704  5C61              movu.w  [r6], r1
  FFF4C706  396B00            bsr.w   sub_FFF4C771  ; XREF OUT: 0xFFF4C771:sub_FFF4C771
  FFF4C709  0534F1FE          bsr.a   loc_FFF3B83D  ; XREF OUT: 0xFFF3B83D:loc_FFF3B83D
  FFF4C70D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4C713  F054              bset    #4, [r5].b
loc_FFF4C715:
  ; XREF IN: 0xFFF4C6F9(Code_Near_Jump)
  FFF4C715  B165              movu.b  4[r6], r5
  FFF4C717  6105              cmp     #0, r5
  FFF4C719  212D              bne.b   loc_FFF4C746  ; XREF OUT: 0xFFF4C746:loc_FFF4C746
loc_FFF4C71B:
  ; XREF IN: 0xFFF4C6BF(Code_Near_Jump)
  FFF4C71B  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4C721  B93D              movu.w  0Ah[r3], r5
  FFF4C723  75559E            cmp     #-62h, r5
  FFF4C726  2120              bne.b   loc_FFF4C746  ; XREF OUT: 0xFFF4C746:loc_FFF4C746
  FFF4C728  FB42FAAE0000      mov.l   #byte_AEFA, r4  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF4C72E  5845              movu.b  [r4], r5
  FFF4C730  6155              cmp     #5, r5
  FFF4C732  2114              bne.b   loc_FFF4C746  ; XREF OUT: 0xFFF4C746:loc_FFF4C746
  FFF4C734  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF4C73A  5845              movu.b  [r4], r5
  FFF4C73C  6195              cmp     #9, r5
  FFF4C73E  18                bne.s   loc_FFF4C746  ; XREF OUT: 0xFFF4C746:loc_FFF4C746
  FFF4C73F  05EE87FD          bsr.a   sub_FFF24F2D  ; XREF OUT: 0xFFF24F2D:sub_FFF24F2D
  FFF4C743  3F6601            rtsd    #4, r6-r6
loc_FFF4C746:
  ; XREF IN: 0xFFF4C719(Code_Near_Jump), 0xFFF4C726(Code_Near_Jump), 0xFFF4C732(Code_Near_Jump), 0xFFF4C73E(Code_Near_Jump)
  FFF4C746  3F6601            rtsd    #4, r6-r6
