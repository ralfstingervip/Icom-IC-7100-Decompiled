; ============================================================================
; Function: sub_FFF2CACF
; Address:  0xFFF2CACF - 0xFFF2CB80 (size=177 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2C34B (sub_FFF2C2D2) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF56456 (sub_FFF56456) [Code_Near_Call]
;   -> 0xFFF1AD69 (sub_FFF1AD69) [Code_Near_Call]
;   -> 0xFFF5640D (sub_FFF5640D) [Code_Near_Call]
; ============================================================================

sub_FFF2CACF:
  ; XREF IN: 0xFFF2C34B(Code_Near_Call)
  FFF2CACF  6E6B              pushm   r6-r11
  FFF2CAD1  60C0              sub     #0Ch, sp
  FFF2CAD3  5C15              movu.w  [r1], r5
  FFF2CAD5  5B49              movu.b  r4, r9
  FFF2CAD7  6A85              shar    #8, r5
  FFF2CAD9  C305              mov.b   r5, 0Ch+var_C[sp]
  FFF2CADB  5C15              movu.w  [r1], r5
  FFF2CADD  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2CAE3  800D              mov.b   r5, 0Ch+var_B[sp]
  FFF2CAE5  59459A            movu.b  9Ah[r4], r5
  FFF2CAE8  EF1B              mov.l   r1, r11
  FFF2CAEA  5B28              movu.b  r2, r8
  FFF2CAEC  660A              mov.l   #0, r10
  FFF2CAEE  6105              cmp     #0, r5
  FFF2CAF0  2038              beq.b   loc_FFF2CB28  ; XREF OUT: 0xFFF2CB28:loc_FFF2CB28
  FFF2CAF2  EF02              mov.l   sp, r2
  FFF2CAF4  710104            add     #0Ch+var_8, sp, r1
  FFF2CAF7  6623              mov.l   #2, r3
  FFF2CAF9  710604            add     #0Ch+var_8, sp, r6
  FFF2CAFC  055A9902          bsr.a   sub_FFF56456  ; XREF OUT: 0xFFF56456:sub_FFF56456
  FFF2CB00  4B86              add     r8, r6
  FFF2CB02  5861              movu.b  [r6], r1
  FFF2CB04  75433B            mov.l   #3Bh, r3 ; ';'
  FFF2CB07  6602              mov.l   #0, r2
  FFF2CB09  EF94              mov.l   r9, r4
  FFF2CB0B  055EE2FE          bsr.a   sub_FFF1AD69  ; XREF OUT: 0xFFF1AD69:sub_FFF1AD69
  FFF2CB0F  C361              mov.b   r1, [r6]
  FFF2CB11  B105              movu.b  0Ch+var_8[sp], r5
  FFF2CB13  6105              cmp     #0, r5
  FFF2CB15  1A                bne.s   loc_FFF2CB1F  ; XREF OUT: 0xFFF2CB1F:loc_FFF2CB1F
  FFF2CB16  B10D              movu.b  0Ch+var_7[sp], r5
  FFF2CB18  6155              cmp     #5, r5
  FFF2CB1A  2205              bgeu.b  loc_FFF2CB1F  ; XREF OUT: 0xFFF2CB1F:loc_FFF2CB1F
  FFF2CB1C  3C0505            mov.b   #5, 0Ch+var_7[sp]
loc_FFF2CB1F:
  ; XREF IN: 0xFFF2CB15(Code_Near_Jump), 0xFFF2CB1A(Code_Near_Jump)
  FFF2CB1F  710204            add     #0Ch+var_8, sp, r2
  FFF2CB22  EF01              mov.l   sp, r1
  FFF2CB24  6623              mov.l   #2, r3
  FFF2CB26  2E3E              bra.b   loc_FFF2CB64  ; XREF OUT: 0xFFF2CB64:loc_FFF2CB64
loc_FFF2CB28:
  ; XREF IN: 0xFFF2CAF0(Code_Near_Jump)
  FFF2CB28  754763            mov.l   #63h, r7 ; 'c'
  FFF2CB2B  6108              cmp     #0, r8
  FFF2CB2D  1C                bne.s   loc_FFF2CB31  ; XREF OUT: 0xFFF2CB31:loc_FFF2CB31
  FFF2CB2E  75473B            mov.l   #3Bh, r7 ; ';'
loc_FFF2CB31:
  ; XREF IN: 0xFFF2CB2D(Code_Near_Jump)
  FFF2CB31  EF02              mov.l   sp, r2
  FFF2CB33  710108            add     #0Ch+var_4, sp, r1
  FFF2CB36  6603              mov.l   #0, r3
  FFF2CB38  710608            add     #0Ch+var_4, sp, r6
  FFF2CB3B  051B9902          bsr.a   sub_FFF56456  ; XREF OUT: 0xFFF56456:sub_FFF56456
  FFF2CB3F  4B86              add     r8, r6
  FFF2CB41  5861              movu.b  [r6], r1
  FFF2CB43  6602              mov.l   #0, r2
  FFF2CB45  EF94              mov.l   r9, r4
  FFF2CB47  EF73              mov.l   r7, r3
  FFF2CB49  0520E2FE          bsr.a   sub_FFF1AD69  ; XREF OUT: 0xFFF1AD69:sub_FFF1AD69
  FFF2CB4D  C361              mov.b   r1, [r6]
  FFF2CB4F  B205              movu.b  0Ch+var_4[sp], r5
  FFF2CB51  6105              cmp     #0, r5
  FFF2CB53  1A                bne.s   loc_FFF2CB5D  ; XREF OUT: 0xFFF2CB5D:loc_FFF2CB5D
  FFF2CB54  B20D              movu.b  0Ch+var_3[sp], r5
  FFF2CB56  6185              cmp     #8, r5
  FFF2CB58  2205              bgeu.b  loc_FFF2CB5D  ; XREF OUT: 0xFFF2CB5D:loc_FFF2CB5D
  FFF2CB5A  3C0908            mov.b   #8, 0Ch+var_3[sp]
loc_FFF2CB5D:
  ; XREF IN: 0xFFF2CB53(Code_Near_Jump), 0xFFF2CB58(Code_Near_Jump)
  FFF2CB5D  710208            add     #0Ch+var_4, sp, r2
  FFF2CB60  EF01              mov.l   sp, r1
  FFF2CB62  6603              mov.l   #0, r3
loc_FFF2CB64:
  ; XREF IN: 0xFFF2CB26(Code_Near_Jump)
  FFF2CB64  05A99802          bsr.a   sub_FFF5640D  ; XREF OUT: 0xFFF5640D:sub_FFF5640D
  FFF2CB68  5804              movu.b  0Ch+var_C[sp], r4
  FFF2CB6A  DF44              mov.w   r4, r4
  FFF2CB6C  6C84              shll    #8, r4
  FFF2CB6E  490401            add     0Ch+var_B[sp], r4
  FFF2CB71  DF44              mov.w   r4, r4
  FFF2CB73  06C4B4            cmp     [r11].uw, r4
  FFF2CB76  15                beq.s   loc_FFF2CB7B  ; XREF OUT: 0xFFF2CB7B:loc_FFF2CB7B
  FFF2CB77  D3B4              mov.w   r4, [r11]
  FFF2CB79  661A              mov.l   #1, r10
loc_FFF2CB7B:
  ; XREF IN: 0xFFF2CB76(Code_Near_Jump)
  FFF2CB7B  EFA1              mov.l   r10, r1
  FFF2CB7D  3F6B09            rtsd    #24h, r6-r11
