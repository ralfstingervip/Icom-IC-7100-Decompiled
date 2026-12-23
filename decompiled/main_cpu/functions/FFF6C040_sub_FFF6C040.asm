; ============================================================================
; Function: sub_FFF6C040
; Address:  0xFFF6C040 - 0xFFF6C08A (size=74 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6C776 (sub_FFF6C663) [Code_Near_Call]
;   <- 0xFFF6C8A1 (sub_FFF6C83B) [Code_Near_Call]
;   <- 0xFFF6C948 (sub_FFF6C83B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6BFEE (sub_FFF6BFEE) [Code_Near_Call]
; ============================================================================

sub_FFF6C040:
  ; XREF IN: 0xFFF6C776(Code_Near_Call), 0xFFF6C8A1(Code_Near_Call), 0xFFF6C948(Code_Near_Call)
  FFF6C040  7EA6              push.l  r6
  FFF6C042  5824              movu.b  [r2], r4
  FFF6C044  6606              mov.l   #0, r6
  FFF6C046  7554FF            cmp     #-1, r4
  FFF6C049  203C              beq.b   loc_FFF6C085  ; XREF OUT: 0xFFF6C085:loc_FFF6C085
  FFF6C04B  B0AD              movu.b  3[r2], r5
  FFF6C04D  755553            cmp     #53h, r5 ; 'S'
  FFF6C050  210C              bne.b   loc_FFF6C05C  ; XREF OUT: 0xFFF6C05C:loc_FFF6C05C
  FFF6C052  75452D            mov.l   #2Dh, r5 ; '-'
  FFF6C055  FD2015            mov.b   r5, [r1+]
  FFF6C058  5824              movu.b  [r2], r4
  FFF6C05A  6616              mov.l   #1, r6
loc_FFF6C05C:
  ; XREF IN: 0xFFF6C050(Code_Near_Jump)
  FFF6C05C  B02D              movu.b  1[r2], r5
  FFF6C05E  5B33              movu.b  r3, r3
  FFF6C060  6C85              shll    #8, r5
  FFF6C062  492502            add     2[r2], r5
  FFF6C065  EF52              mov.l   r5, r2
  FFF6C067  7612E803          mul     #3E8h, r2
  FFF6C06B  FD749206          divu    #6, r2
  FFF6C06F  6252              add     #5, r2
  FFF6C071  FD74920A          divu    #0Ah, r2
  FFF6C075  EF45              mov.l   r4, r5
  FFF6C077  771540420F        mul     #0F4240h, r5
  FFF6C07C  4B52              add     r5, r2
  FFF6C07E  6614              mov.l   #1, r4
  FFF6C080  396EFF            bsr.w   sub_FFF6BFEE  ; XREF OUT: 0xFFF6BFEE:sub_FFF6BFEE
  FFF6C083  4B16              add     r1, r6
loc_FFF6C085:
  ; XREF IN: 0xFFF6C049(Code_Near_Jump)
  FFF6C085  5B61              movu.b  r6, r1
  FFF6C087  3F6601            rtsd    #4, r6-r6
