; ============================================================================
; Function: sub_FFF77F19
; Address:  0xFFF77F19 - 0xFFF77FA9 (size=144 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF5DD92 (sub_FFF5DD10) [Code_Near_Call]
;   <- 0xFFF639C4 (sub_FFF639A5) [Code_Near_Call]
;   <- 0xFFF63C32 (sub_FFF63BCD) [Code_Near_Call]
;   <- 0xFFF78868 (sub_FFF78801) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7A5BE (sub_FFF7A5BE) [Code_Near_Call]
; ============================================================================

sub_FFF77F19:
  ; XREF IN: 0xFFF5DD92(Code_Near_Call), 0xFFF639C4(Code_Near_Call), 0xFFF63C32(Code_Near_Call), 0xFFF78868(Code_Near_Call)
  FFF77F19  6E6A              pushm   r6-r10
  FFF77F1B  EF38              mov.l   r3, r8
  FFF77F1D  EF2A              mov.l   r2, r10
  FFF77F1F  EF19              mov.l   r1, r9
  FFF77F21  EC17              mov.l   [r1], r7
loc_FFF77F23:
  ; XREF IN: 0xFFF77FA3(Code_Near_Jump)
  FFF77F23  5875              movu.b  [r7], r5
  FFF77F25  75552F            cmp     #2Fh, r5 ; '/'
  FFF77F28  2079              beq.b   loc_FFF77FA1  ; XREF OUT: 0xFFF77FA1:loc_FFF77FA1
  FFF77F2A  75555C            cmp     #5Ch, r5 ; '\'
  FFF77F2D  2074              beq.b   loc_FFF77FA1  ; XREF OUT: 0xFFF77FA1:loc_FFF77FA1
  FFF77F2F  755520            cmp     #20h, r5 ; ' '
  FFF77F32  206F              beq.b   loc_FFF77FA1  ; XREF OUT: 0xFFF77FA1:loc_FFF77FA1
  FFF77F34  E397              mov.l   r7, [r9]
  FFF77F36  5875              movu.b  [r7], r5
  FFF77F38  6105              cmp     #0, r5
  FFF77F3A  1E                bne.s   loc_FFF77F40  ; XREF OUT: 0xFFF77F40:loc_FFF77F40
  FFF77F3B  6601              mov.l   #0, r1
  FFF77F3D  3F6A05            rtsd    #14h, r6-r10
loc_FFF77F40:
  ; XREF IN: 0xFFF77F3A(Code_Near_Jump), 0xFFF77F63(Code_Near_Jump)
  FFF77F40  6105              cmp     #0, r5
  FFF77F42  2023              beq.b   loc_FFF77F65  ; XREF OUT: 0xFFF77F65:loc_FFF77F65
  FFF77F44  75552F            cmp     #2Fh, r5 ; '/'
  FFF77F47  201E              beq.b   loc_FFF77F65  ; XREF OUT: 0xFFF77F65:loc_FFF77F65
  FFF77F49  75555C            cmp     #5Ch, r5 ; '\'
  FFF77F4C  2019              beq.b   loc_FFF77F65  ; XREF OUT: 0xFFF77F65:loc_FFF77F65
  FFF77F4E  EF71              mov.l   r7, r1
  FFF77F50  056E2600          bsr.a   sub_FFF7A5BE  ; XREF OUT: 0xFFF7A5BE:sub_FFF7A5BE
  FFF77F54  6101              cmp     #0, r1
  FFF77F56  2A09              bgt.b   loc_FFF77F5F  ; XREF OUT: 0xFFF77F5F:loc_FFF77F5F
  FFF77F58  FB1AEEB9          mov.l   #-4612h, r1
  FFF77F5C  3F6A05            rtsd    #14h, r6-r10
loc_FFF77F5F:
  ; XREF IN: 0xFFF77F56(Code_Near_Jump)
  FFF77F5F  4B17              add     r1, r7
  FFF77F61  5875              movu.b  [r7], r5
  FFF77F63  2EDD              bra.b   loc_FFF77F40  ; XREF OUT: 0xFFF77F40:loc_FFF77F40
loc_FFF77F65:
  ; XREF IN: 0xFFF77F42(Code_Near_Jump), 0xFFF77F47(Code_Near_Jump), 0xFFF77F4C(Code_Near_Jump)
  FFF77F65  EC92              mov.l   [r9], r2
  FFF77F67  6018              sub     #1, r8
  FFF77F69  FF0627            sub     r2, r7, r6
  FFF77F6C  FB1AF4B9          mov.l   #-460Ch, r1
  FFF77F70  4786              cmp     r8, r6
  FFF77F72  2A34              bgt.b   loc_FFF77FA6  ; XREF OUT: 0xFFF77FA6:loc_FFF77FA6
  FFF77F74  EF63              mov.l   r6, r3
  FFF77F76  EFA1              mov.l   r10, r1
  FFF77F78  7F8F              smovf
  FFF77F7A  6605              mov.l   #0, r5
  FFF77F7C  FE06A5            mov.b   r5, [r6, r10]
loc_FFF77F7F:
  ; XREF IN: 0xFFF77F9F(Code_Near_Jump)
  FFF77F7F  5875              movu.b  [r7], r5
  FFF77F81  75552F            cmp     #2Fh, r5 ; '/'
  FFF77F84  2019              beq.b   loc_FFF77F9D  ; XREF OUT: 0xFFF77F9D:loc_FFF77F9D
  FFF77F86  75555C            cmp     #5Ch, r5 ; '\'
  FFF77F89  2014              beq.b   loc_FFF77F9D  ; XREF OUT: 0xFFF77F9D:loc_FFF77F9D
  FFF77F8B  755520            cmp     #20h, r5 ; ' '
  FFF77F8E  200F              beq.b   loc_FFF77F9D  ; XREF OUT: 0xFFF77F9D:loc_FFF77F9D
  FFF77F90  E397              mov.l   r7, [r9]
  FFF77F92  5875              movu.b  [r7], r5
  FFF77F94  6611              mov.l   #1, r1
  FFF77F96  6105              cmp     #0, r5
  FFF77F98  200E              beq.b   loc_FFF77FA6  ; XREF OUT: 0xFFF77FA6:loc_FFF77FA6
  FFF77F9A  6621              mov.l   #2, r1
  FFF77F9C  0A                bra.s   loc_FFF77FA6  ; XREF OUT: 0xFFF77FA6:loc_FFF77FA6
loc_FFF77F9D:
  ; XREF IN: 0xFFF77F84(Code_Near_Jump), 0xFFF77F89(Code_Near_Jump), 0xFFF77F8E(Code_Near_Jump)
  FFF77F9D  6217              add     #1, r7
  FFF77F9F  2EE0              bra.b   loc_FFF77F7F  ; XREF OUT: 0xFFF77F7F:loc_FFF77F7F
loc_FFF77FA1:
  ; XREF IN: 0xFFF77F28(Code_Near_Jump), 0xFFF77F2D(Code_Near_Jump), 0xFFF77F32(Code_Near_Jump)
  FFF77FA1  6217              add     #1, r7
  FFF77FA3  3880FF            bra.w   loc_FFF77F23  ; XREF OUT: 0xFFF77F23:loc_FFF77F23
loc_FFF77FA6:
  ; XREF IN: 0xFFF77F72(Code_Near_Jump), 0xFFF77F98(Code_Near_Jump), 0xFFF77F9C(Code_Near_Jump)
  FFF77FA6  3F6A05            rtsd    #14h, r6-r10
