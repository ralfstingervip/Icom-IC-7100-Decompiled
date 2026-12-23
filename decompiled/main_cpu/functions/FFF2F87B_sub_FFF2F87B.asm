; ============================================================================
; Function: sub_FFF2F87B
; Address:  0xFFF2F87B - 0xFFF2F945 (size=202 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF30428 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30454 (sub_FFF30325) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
; ============================================================================

sub_FFF2F87B:
  ; XREF IN: 0xFFF30428(Code_Near_Call), 0xFFF30454(Code_Near_Call)
  FFF2F87B  6E6B              pushm   r6-r11
  FFF2F87D  711713            add     #13h, r1, r7
  FFF2F880  EF29              mov.l   r2, r9
  FFF2F882  EF16              mov.l   r1, r6
  FFF2F884  EF71              mov.l   r7, r1
  FFF2F886  66D3              mov.l   #0Dh, r3
  FFF2F888  754220            mov.l   #20h, r2 ; ' '
  FFF2F88B  7F88              sstr.b
  FFF2F88D  716801            add     #1, r6, r8
  FFF2F890  EF81              mov.l   r8, r1
  FFF2F892  754312            mov.l   #12h, r3
  FFF2F895  754220            mov.l   #20h, r2 ; ' '
  FFF2F898  7F88              sstr.b
  FFF2F89A  719B13            add     #13h, r9, r11
  FFF2F89D  EFB1              mov.l   r11, r1
  FFF2F89F  66D3              mov.l   #0Dh, r3
  FFF2F8A1  754220            mov.l   #20h, r2 ; ' '
  FFF2F8A4  7F88              sstr.b
  FFF2F8A6  719A01            add     #1, r9, r10
  FFF2F8A9  EFA1              mov.l   r10, r1
  FFF2F8AB  754312            mov.l   #12h, r3
  FFF2F8AE  754220            mov.l   #20h, r2 ; ' '
  FFF2F8B1  7F88              sstr.b
  FFF2F8B3  FB521DD60000      mov.l   #byte_D61D, r5  ; XREF OUT: 0x0000D61D:byte_D61D
  FFF2F8B9  F55548            btst    #5, 48h[r5].b
  FFF2F8BC  213E              bne.b   loc_FFF2F8FA  ; XREF OUT: 0xFFF2F8FA:loc_FFF2F8FA
  FFF2F8BE  EF71              mov.l   r7, r1
  FFF2F8C0  FB22B2340000      mov.l   #byte_34B2, r2  ; XREF OUT: 0x000034B2:byte_34B2
  FFF2F8C6  6683              mov.l   #8, r3
  FFF2F8C8  7F8F              smovf
  FFF2F8CA  EF81              mov.l   r8, r1
  FFF2F8CC  FB2241D60000      mov.l   #byte_D641, r2  ; XREF OUT: 0x0000D641:byte_D641
  FFF2F8D2  754312            mov.l   #12h, r3
  FFF2F8D5  7F8F              smovf
  FFF2F8D7  394AC5            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF2F8DA  EF13              mov.l   r1, r3
  FFF2F8DC  EF81              mov.l   r8, r1
  FFF2F8DE  754212            mov.l   #12h, r2
  FFF2F8E1  05A6BAFE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF2F8E5  6101              cmp     #0, r1
  FFF2F8E7  1E                bne.s   loc_FFF2F8ED  ; XREF OUT: 0xFFF2F8ED:loc_FFF2F8ED
  FFF2F8E8  F86401            mov.b   #1, [r6]
  FFF2F8EB  2E0F              bra.b   loc_FFF2F8FA  ; XREF OUT: 0xFFF2F8FA:loc_FFF2F8FA
loc_FFF2F8ED:
  ; XREF IN: 0xFFF2F8E7(Code_Near_Jump)
  FFF2F8ED  FB321AD60000      mov.l   #byte_D61A, r3  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF2F8F3  B03C              movu.b  1[r3], r4
  FFF2F8F5  6104              cmp     #0, r4
  FFF2F8F7  FCD060            sceq.b  [r6]
loc_FFF2F8FA:
  ; XREF IN: 0xFFF2F8BC(Code_Near_Jump), 0xFFF2F8EB(Code_Near_Jump)
  FFF2F8FA  FB521DD60000      mov.l   #byte_D61D, r5  ; XREF OUT: 0x0000D61D:byte_D61D
  FFF2F900  F55448            btst    #4, 48h[r5].b
  FFF2F903  213F              bne.b   loc_FFF2F942  ; XREF OUT: 0xFFF2F942:loc_FFF2F942
  FFF2F905  EFB1              mov.l   r11, r1
  FFF2F907  FB22BA340000      mov.l   #byte_34BA, r2  ; XREF OUT: 0x000034BA:byte_34BA
  FFF2F90D  6683              mov.l   #8, r3
  FFF2F90F  7F8F              smovf
  FFF2F911  EFA1              mov.l   r10, r1
  FFF2F913  FB2253D60000      mov.l   #byte_D653, r2  ; XREF OUT: 0x0000D653:byte_D653
  FFF2F919  754312            mov.l   #12h, r3
  FFF2F91C  7F8F              smovf
  FFF2F91E  3903C5            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF2F921  EF13              mov.l   r1, r3
  FFF2F923  EFA1              mov.l   r10, r1
  FFF2F925  754212            mov.l   #12h, r2
  FFF2F928  055FBAFE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF2F92C  6101              cmp     #0, r1
  FFF2F92E  1F                bne.s   loc_FFF2F935  ; XREF OUT: 0xFFF2F935:loc_FFF2F935
  FFF2F92F  F89401            mov.b   #1, [r9]
  FFF2F932  3F6B06            rtsd    #18h, r6-r11
loc_FFF2F935:
  ; XREF IN: 0xFFF2F92E(Code_Near_Jump)
  FFF2F935  FB321AD60000      mov.l   #byte_D61A, r3  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF2F93B  B03D              movu.b  1[r3], r5
  FFF2F93D  6105              cmp     #0, r5
  FFF2F93F  FCD090            sceq.b  [r9]
loc_FFF2F942:
  ; XREF IN: 0xFFF2F903(Code_Near_Jump)
  FFF2F942  3F6B06            rtsd    #18h, r6-r11
