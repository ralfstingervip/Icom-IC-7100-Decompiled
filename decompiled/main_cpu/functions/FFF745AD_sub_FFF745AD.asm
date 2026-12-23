; ============================================================================
; Function: sub_FFF745AD
; Address:  0xFFF745AD - 0xFFF746A5 (size=248 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF7258C (sub_FFF7254A) [Code_Near_Call]
;   <- 0xFFF725F9 (sub_FFF725A8) [Code_Near_Call]
;   <- 0xFFF746F5 (sub_FFF746A5) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF77924 (sub_FFF77924) [Code_Near_Call]
;   -> 0xFFF77385 (sub_FFF77385) [Code_Near_Call]
;   -> 0xFFF71FD9 (sub_FFF71FD9) [Code_Near_Call]
;   -> 0xFFF773A0 (sub_FFF773A0) [Code_Near_Call]
;   -> 0xFFF72066 (sub_FFF72066) [Code_Near_Call]
; ============================================================================

sub_FFF745AD:
  ; XREF IN: 0xFFF7258C(Code_Near_Call), 0xFFF725F9(Code_Near_Call), 0xFFF746F5(Code_Near_Call)
  FFF745AD  6E6B              pushm   r6-r11
  FFF745AF  7100F0            add     #-10h, sp, sp
  FFF745B2  ED1A0D            mov.l   34h[r1], r10
  FFF745B5  A915              mov.l   10h[r1], r5
  FFF745B7  EF2B              mov.l   r2, r11
  FFF745B9  EF18              mov.l   r1, r8
  FFF745BB  EDA61E            mov.l   78h[r10], r6
  FFF745BE  ED190E            mov.l   38h[r1], r9
  FFF745C1  EF57              mov.l   r5, r7
  FFF745C3  7DF5              btst    #1Fh, r5
  FFF745C5  13                beq.s   loc_FFF745C8  ; XREF OUT: 0xFFF745C8:loc_FFF745C8
  FFF745C6  6607              mov.l   #0, r7
loc_FFF745C8:
  ; XREF IN: 0xFFF745C5(Code_Near_Jump)
  FFF745C8  7EA0              push.l  sp
  FFF745CA  ED6422            mov.l   88h[r6], r4
  FFF745CD  ED9203            mov.l   0Ch[r9], r2
  FFF745D0  6623              mov.l   #2, r3
  FFF745D2  EFA1              mov.l   r10, r1
  FFF745D4  05503300          bsr.a   sub_FFF77924  ; XREF OUT: 0xFFF77924:sub_FFF77924
  FFF745D8  6240              add     #4, sp
  FFF745DA  6101              cmp     #0, r1
  FFF745DC  2805              bge.b   loc_FFF745E1  ; XREF OUT: 0xFFF745E1:loc_FFF745E1
  FFF745DE  38C400            bra.w   loc_FFF746A2  ; XREF OUT: 0xFFF746A2:loc_FFF746A2
loc_FFF745E1:
  ; XREF IN: 0xFFF745DC(Code_Near_Jump)
  FFF745E1  ED6422            mov.l   88h[r6], r4
  FFF745E4  4741              cmp     r4, r1
  FFF745E6  3BAE00            bne.w   loc_FFF74694  ; XREF OUT: 0xFFF74694:loc_FFF74694
  FFF745E9  ED9505            mov.l   14h[r9], r5
  FFF745EC  6014              sub     #1, r4
  FFF745EE  7155E0            add     #-20h, r5, r5
  FFF745F1  A80E              mov.l   10h+var_C[sp], r6
  FFF745F3  5345              and     r4, r5
  FFF745F5  EF01              mov.l   sp, r1
  FFF745F7  4B56              add     r5, r6
  FFF745F9  058C2D00          bsr.a   sub_FFF77385  ; XREF OUT: 0xFFF77385:sub_FFF77385
  FFF745FD  5D8501            movu.w  2[r8], r5
  FFF74600  7C35              btst    #3, r5
  FFF74602  2051              beq.b   loc_FFF74653  ; XREF OUT: 0xFFF74653:loc_FFF74653
  FFF74604  FD8875            shlr    #8, r7, r5
  FFF74607  86E7              mov.b   r7, 1Ah[r6]
  FFF74609  86ED              mov.b   r5, 1Bh[r6]
  FFF7460B  FD9075            shlr    #10h, r7, r5
  FFF7460E  6987              shlr    #18h, r7
  FFF74610  8565              mov.b   r5, 14h[r6]
  FFF74612  856F              mov.b   r7, 15h[r6]
  FFF74614  ED8505            mov.l   14h[r8], r5
  FFF74617  8765              mov.b   r5, 1Ch[r6]
  FFF74619  ED8505            mov.l   14h[r8], r5
  FFF7461C  6A85              shar    #8, r5
  FFF7461E  876D              mov.b   r5, 1Dh[r6]
  FFF74620  ED8505            mov.l   14h[r8], r5
  FFF74623  6B05              shar    #10h, r5
  FFF74625  87E5              mov.b   r5, 1Eh[r6]
  FFF74627  ED8505            mov.l   14h[r8], r5
  FFF7462A  6B85              shar    #18h, r5
  FFF7462C  87ED              mov.b   r5, 1Fh[r6]
  FFF7462E  ED8509            mov.l   24h[r8], r5
  FFF74631  82ED              mov.b   r5, 0Bh[r6]
  FFF74633  5DA502            movu.w  4[r10], r5
  FFF74636  7CC5              btst    #0Ch, r5
  FFF74638  2115              bne.b   loc_FFF7464D  ; XREF OUT: 0xFFF7464D:loc_FFF7464D
  FFF7463A  7EAA              push.l  r10
  FFF7463C  ED8406            mov.l   18h[r8], r4
  FFF7463F  71630D            add     #0Dh, r6, r3
  FFF74642  71620E            add     #0Eh, r6, r2
  FFF74645  716110            add     #10h, r6, r1
  FFF74648  3991D9            bsr.w   sub_FFF71FD9  ; XREF OUT: 0xFFF71FD9:sub_FFF71FD9
  FFF7464B  6240              add     #4, sp
loc_FFF7464D:
  ; XREF IN: 0xFFF74638(Code_Near_Jump)
  FFF7464D  610B              cmp     #0, r11
  FFF7464F  14                beq.s   loc_FFF74653  ; XREF OUT: 0xFFF74653:loc_FFF74653
  FFF74650  E18B05            mov.l   14h[r8], [r11]
loc_FFF74653:
  ; XREF IN: 0xFFF74602(Code_Near_Jump), 0xFFF7464F(Code_Near_Jump)
  FFF74653  6603              mov.l   #0, r3
  FFF74655  7EA3              push.l  r3
  FFF74657  ED8407            mov.l   1Ch[r8], r4
  FFF7465A  716216            add     #16h, r6, r2
  FFF7465D  716118            add     #18h, r6, r1
  FFF74660  3979D9            bsr.w   sub_FFF71FD9  ; XREF OUT: 0xFFF71FD9:sub_FFF71FD9
  FFF74663  6240              add     #4, sp
  FFF74665  7EAA              push.l  r10
  FFF74667  ED8408            mov.l   20h[r8], r4
  FFF7466A  6603              mov.l   #0, r3
  FFF7466C  716112            add     #12h, r6, r1
  FFF7466F  EF32              mov.l   r3, r2
  FFF74671  3968D9            bsr.w   sub_FFF71FD9  ; XREF OUT: 0xFFF71FD9:sub_FFF71FD9
  FFF74674  6240              add     #4, sp
  FFF74676  EF01              mov.l   sp, r1
  FFF74678  FB2A0004          mov.l   #400h, r2
  FFF7467C  05242D00          bsr.a   sub_FFF773A0  ; XREF OUT: 0xFFF773A0:sub_FFF773A0
  FFF74680  EF01              mov.l   sp, r1
  FFF74682  39E4D9            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
  FFF74685  711600            add     #0, r1, r6
  FFF74688  2115              bne.b   loc_FFF7469D  ; XREF OUT: 0xFFF7469D:loc_FFF7469D
  FFF7468A  5D8501            movu.w  2[r8], r5
  FFF7468D  7525F1            and     #-0Fh, r5
  FFF74690  D78501            mov.w   r5, 2[r8]
  FFF74693  0A                bra.s   loc_FFF7469D  ; XREF OUT: 0xFFF7469D:loc_FFF7469D
loc_FFF74694:
  ; XREF IN: 0xFFF745E6(Code_Near_Jump)
  FFF74694  EF01              mov.l   sp, r1
  FFF74696  39D0D9            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
  FFF74699  FB6AFFB9          mov.l   #-4601h, r6
loc_FFF7469D:
  ; XREF IN: 0xFFF74688(Code_Near_Jump), 0xFFF74693(Code_Near_Jump)
  FFF7469D  EF61              mov.l   r6, r1
  FFF7469F  3F6B0A            rtsd    #28h, r6-r11 ; '('
loc_FFF746A2:
  ; XREF IN: 0xFFF745DE(Code_Near_Jump)
  FFF746A2  3F6B0A            rtsd    #28h, r6-r11
