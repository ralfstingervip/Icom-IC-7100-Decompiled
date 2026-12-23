; ============================================================================
; Function: sub_FFF6C08A
; Address:  0xFFF6C08A - 0xFFF6C0D4 (size=74 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6C78C (sub_FFF6C663) [Code_Near_Call]
;   <- 0xFFF6C8B7 (sub_FFF6C83B) [Code_Near_Call]
;   <- 0xFFF6C95E (sub_FFF6C83B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6BFEE (sub_FFF6BFEE) [Code_Near_Call]
; ============================================================================

sub_FFF6C08A:
  ; XREF IN: 0xFFF6C78C(Code_Near_Call), 0xFFF6C8B7(Code_Near_Call), 0xFFF6C95E(Code_Near_Call)
  FFF6C08A  7EA6              push.l  r6
  FFF6C08C  5824              movu.b  [r2], r4
  FFF6C08E  6606              mov.l   #0, r6
  FFF6C090  7554FF            cmp     #-1, r4
  FFF6C093  203C              beq.b   loc_FFF6C0CF  ; XREF OUT: 0xFFF6C0CF:loc_FFF6C0CF
  FFF6C095  B0AD              movu.b  3[r2], r5
  FFF6C097  755557            cmp     #57h, r5 ; 'W'
  FFF6C09A  210C              bne.b   loc_FFF6C0A6  ; XREF OUT: 0xFFF6C0A6:loc_FFF6C0A6
  FFF6C09C  75452D            mov.l   #2Dh, r5 ; '-'
  FFF6C09F  FD2015            mov.b   r5, [r1+]
  FFF6C0A2  5824              movu.b  [r2], r4
  FFF6C0A4  6616              mov.l   #1, r6
loc_FFF6C0A6:
  ; XREF IN: 0xFFF6C09A(Code_Near_Jump)
  FFF6C0A6  B02D              movu.b  1[r2], r5
  FFF6C0A8  5B33              movu.b  r3, r3
  FFF6C0AA  6C85              shll    #8, r5
  FFF6C0AC  492502            add     2[r2], r5
  FFF6C0AF  EF52              mov.l   r5, r2
  FFF6C0B1  7612E803          mul     #3E8h, r2
  FFF6C0B5  FD749206          divu    #6, r2
  FFF6C0B9  6252              add     #5, r2
  FFF6C0BB  FD74920A          divu    #0Ah, r2
  FFF6C0BF  EF45              mov.l   r4, r5
  FFF6C0C1  771540420F        mul     #0F4240h, r5
  FFF6C0C6  4B52              add     r5, r2
  FFF6C0C8  6614              mov.l   #1, r4
  FFF6C0CA  3924FF            bsr.w   sub_FFF6BFEE  ; XREF OUT: 0xFFF6BFEE:sub_FFF6BFEE
  FFF6C0CD  4B16              add     r1, r6
loc_FFF6C0CF:
  ; XREF IN: 0xFFF6C093(Code_Near_Jump)
  FFF6C0CF  5B61              movu.b  r6, r1
  FFF6C0D1  3F6601            rtsd    #4, r6-r6
