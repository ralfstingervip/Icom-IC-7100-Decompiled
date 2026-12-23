; ============================================================================
; Function: sub_FFF12159
; Address:  0xFFF12159 - 0xFFF121E0 (size=135 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11E2D (sub_FFF11D3E) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF4FA7D (sub_FFF4FA7D) [Code_Near_Call]
;   -> 0xFFF4D361 (sub_FFF4D361) [Code_Near_Call]
;   -> 0xFFF4E0DF (sub_FFF4E0DF) [Code_Near_Call]
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
;   -> 0xFFF28039 (sub_FFF28039) [Code_Near_Call]
; ============================================================================

sub_FFF12159:
  ; XREF IN: 0xFFF11E2D(Code_Near_Call)
  FFF12159  7EA6              push.l  r6
  FFF1215B  7100E8            add     #-18h, sp, sp
  FFF1215E  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF12164  F55750            btst    #7, 50h[r5].b
  FFF12167  2076              beq.b   loc_FFF121DD  ; XREF OUT: 0xFFF121DD:loc_FFF121DD
  FFF12169  0514D903          bsr.a   sub_FFF4FA7D  ; XREF OUT: 0xFFF4FA7D:sub_FFF4FA7D
  FFF1216D  E301              mov.l   r1, 18h+var_18[sp]
  FFF1216F  5804              movu.b  18h+var_18[sp], r4
  FFF12171  6104              cmp     #0, r4
  FFF12173  206A              beq.b   loc_FFF121DD  ; XREF OUT: 0xFFF121DD:loc_FFF121DD
  FFF12175  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF1217B  F15F50            bclr    #7, 50h[r5].b
  FFF1217E  6124              cmp     #2, r4
  FFF12180  215D              bne.b   loc_FFF121DD  ; XREF OUT: 0xFFF121DD:loc_FFF121DD
  FFF12182  710104            add     #18h+var_14, sp, r1
  FFF12185  754312            mov.l   #12h, r3
  FFF12188  754220            mov.l   #20h, r2 ; ' '
  FFF1218B  7F88              sstr.b
  FFF1218D  B80A              movu.w  18h+var_16[sp], r2
  FFF1218F  710104            add     #18h+var_14, sp, r1
  FFF12192  05CFB103          bsr.a   sub_FFF4D361  ; XREF OUT: 0xFFF4D361:sub_FFF4D361
  FFF12196  B00D              movu.b  18h+var_17[sp], r5
  FFF12198  6105              cmp     #0, r5
  FFF1219A  200C              beq.b   loc_FFF121A6  ; XREF OUT: 0xFFF121A6:loc_FFF121A6
  FFF1219C  710104            add     #18h+var_14, sp, r1
  FFF1219F  754212            mov.l   #12h, r2
  FFF121A2  053DBF03          bsr.a   sub_FFF4E0DF  ; XREF OUT: 0xFFF4E0DF:sub_FFF4E0DF
loc_FFF121A6:
  ; XREF IN: 0xFFF1219A(Code_Near_Jump)
  FFF121A6  057B9C01          bsr.a   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF121AA  EF13              mov.l   r1, r3
  FFF121AC  710104            add     #18h+var_14, sp, r1
  FFF121AF  754212            mov.l   #12h, r2
  FFF121B2  05D59100          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF121B6  711600            add     #0, r1, r6
  FFF121B9  201C              beq.b   loc_FFF121D5  ; XREF OUT: 0xFFF121D5:loc_FFF121D5
  FFF121BB  710204            add     #18h+var_14, sp, r2
  FFF121BE  FB12712C0000      mov.l   #byte_2C71, r1  ; XREF OUT: 0x00002C71:byte_2C71
  FFF121C4  EF63              mov.l   r6, r3
  FFF121C6  05735E01          bsr.a   sub_FFF28039  ; XREF OUT: 0xFFF28039:sub_FFF28039
  FFF121CA  6226              add     #2, r6
  FFF121CC  FB42362C0000      mov.l   #byte_2C36, r4  ; XREF OUT: 0x00002C36:byte_2C36
  FFF121D2  C7464F            mov.b   r6, 4Fh[r4]
loc_FFF121D5:
  ; XREF IN: 0xFFF121B9(Code_Near_Jump)
  FFF121D5  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF121DB  F054              bset    #4, [r5].b
loc_FFF121DD:
  ; XREF IN: 0xFFF12167(Code_Near_Jump), 0xFFF12173(Code_Near_Jump), 0xFFF12180(Code_Near_Jump)
  FFF121DD  3F6607            rtsd    #1Ch, r6-r6
