; ============================================================================
; Function: sub_FFF71F74
; Address:  0xFFF71F74 - 0xFFF71FD9 (size=101 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF74145 (sub_FFF73FA3) [Code_Near_Call]
;   <- 0xFFF74153 (sub_FFF73FA3) [Code_Near_Call]
;   <- 0xFFF74160 (sub_FFF73FA3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7A9FF (sub_FFF7A9FF) [Code_Near_Call]
; ============================================================================

sub_FFF71F74:
  ; XREF IN: 0xFFF74145(Code_Near_Call), 0xFFF74153(Code_Near_Call), 0xFFF74160(Code_Near_Call)
  FFF71F74  7EA6              push.l  r6
  FFF71F76  6080              sub     #8, sp
  FFF71F78  EF4F              mov.l   r4, r15
  FFF71F7A  EF16              mov.l   r1, r6
  FFF71F7C  6604              mov.l   #0, r4
  FFF71F7E  6103              cmp     #0, r3
  FFF71F80  200D              beq.b   loc_FFF71F8D  ; XREF OUT: 0xFFF71F8D:loc_FFF71F8D
  FFF71F82  B03D              movu.b  1[r3], r5
  FFF71F84  6C85              shll    #8, r5
  FFF71F86  4835              add     [r3], r5
  FFF71F88  FDC154            shll    #1, r5, r4
  FFF71F8B  4BF4              add     r15, r4
loc_FFF71F8D:
  ; XREF IN: 0xFFF71F80(Code_Near_Jump)
  FFF71F8D  EF45              mov.l   r4, r5
  FFF71F8F  75253F            and     #3Fh, r5 ; '?'
  FFF71F92  C305              mov.b   r5, 8+var_8[sp]
  FFF71F94  FDA645            shar    #6, r4, r5
  FFF71F97  6AC4              shar    #0Ch, r4
  FFF71F99  75253F            and     #3Fh, r5 ; '?'
  FFF71F9C  75241F            and     #1Fh, r4
  FFF71F9F  800D              mov.b   r5, 8+var_7[sp]
  FFF71FA1  8084              mov.b   r4, 8+var_6[sp]
  FFF71FA3  B02D              movu.b  1[r2], r5
  FFF71FA5  5824              movu.b  [r2], r4
  FFF71FA7  6C85              shll    #8, r5
  FFF71FA9  4B54              add     r5, r4
  FFF71FAB  EF45              mov.l   r4, r5
  FFF71FAD  75251F            and     #1Fh, r5
  FFF71FB0  808D              mov.b   r5, 8+var_5[sp]
  FFF71FB2  FDA545            shar    #5, r4, r5
  FFF71FB5  6A94              shar    #9, r4
  FFF71FB7  64F5              and     #0Fh, r5
  FFF71FB9  75247F            and     #7Fh, r4
  FFF71FBC  8105              mov.b   r5, 8+var_4[sp]
  FFF71FBE  7245BC07          add     #7BCh, r4, r5
  FFF71FC2  908D              mov.w   r5, 8+var_2[sp]
  FFF71FC4  EF01              mov.l   sp, r1
  FFF71FC6  05398A00          bsr.a   sub_FFF7A9FF  ; XREF OUT: 0xFFF7A9FF:sub_FFF7A9FF
  FFF71FCA  7501FF            cmp     #-1, r1
  FFF71FCD  1F                bne.s   loc_FFF71FD4  ; XREF OUT: 0xFFF71FD4:loc_FFF71FD4
  FFF71FCE  F86600            mov.l   #0, [r6]
  FFF71FD1  3F6603            rtsd    #0Ch, r6-r6
loc_FFF71FD4:
  ; XREF IN: 0xFFF71FCD(Code_Near_Jump)
  FFF71FD4  E361              mov.l   r1, [r6]
  FFF71FD6  3F6603            rtsd    #0Ch, r6-r6
