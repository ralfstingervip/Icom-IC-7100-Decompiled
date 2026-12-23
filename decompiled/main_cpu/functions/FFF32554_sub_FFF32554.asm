; ============================================================================
; Function: sub_FFF32554
; Address:  0xFFF32554 - 0xFFF325E7 (size=147 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF31C46 (sub_FFF31C17) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF323C2 (sub_FFF323C2) [Code_Near_Call]
;   -> 0xFFF32403 (sub_FFF32403) [Code_Near_Call]
;   -> 0xFFF2C42E (sub_FFF2C42E) [Code_Near_Call]
; ============================================================================

sub_FFF32554:
  ; XREF IN: 0xFFF31C46(Code_Near_Call)
  FFF32554  6E6B              pushm   r6-r11
  FFF32556  7100F0            add     #-10h, sp, sp
  FFF32559  5F25              movu.w  r2, r5
  FFF3255B  EF18              mov.l   r1, r8
  FFF3255D  7555FC            cmp     #-4, r5
  FFF32560  2114              bne.b   loc_FFF32574  ; XREF OUT: 0xFFF32574:loc_FFF32574
  FFF32562  FB32F6F10000      mov.l   #byte_F1F6, r3  ; XREF OUT: 0x0000F1F6:byte_F1F6
  FFF32568  FB22F3F10000      mov.l   #byte_F1F3, r2  ; XREF OUT: 0x0000F1F3:byte_F1F3
  FFF3256E  EF01              mov.l   sp, r1
  FFF32570  3952FE            bsr.w   sub_FFF323C2  ; XREF OUT: 0xFFF323C2:sub_FFF323C2
  FFF32573  0A                bra.s   loc_FFF3257D  ; XREF OUT: 0xFFF3257D:loc_FFF3257D
loc_FFF32574:
  ; XREF IN: 0xFFF32560(Code_Near_Jump)
  FFF32574  EF01              mov.l   sp, r1
  FFF32576  6673              mov.l   #7, r3
  FFF32578  754299            mov.l   #-67h, r2
  FFF3257B  7F88              sstr.b
loc_FFF3257D:
  ; XREF IN: 0xFFF32573(Code_Near_Jump)
  FFF3257D  EF03              mov.l   sp, r3
  FFF3257F  710108            add     #10h+var_8, sp, r1
  FFF32582  6614              mov.l   #1, r4
  FFF32584  6682              mov.l   #8, r2
  FFF32586  718B04            add     #4, r8, r11
  FFF32589  397AFE            bsr.w   sub_FFF32403  ; XREF OUT: 0xFFF32403:sub_FFF32403
  FFF3258C  EFB1              mov.l   r11, r1
  FFF3258E  6643              mov.l   #4, r3
  FFF32590  754220            mov.l   #20h, r2 ; ' '
  FFF32593  7F88              sstr.b
  FFF32595  718A08            add     #8, r8, r10
  FFF32598  EFA1              mov.l   r10, r1
  FFF3259A  6623              mov.l   #2, r3
  FFF3259C  754220            mov.l   #20h, r2 ; ' '
  FFF3259F  7F88              sstr.b
  FFF325A1  71890A            add     #0Ah, r8, r9
  FFF325A4  EF91              mov.l   r9, r1
  FFF325A6  6623              mov.l   #2, r3
  FFF325A8  754220            mov.l   #20h, r2 ; ' '
  FFF325AB  7F88              sstr.b
  FFF325AD  71870C            add     #0Ch, r8, r7
  FFF325B0  EF71              mov.l   r7, r1
  FFF325B2  6623              mov.l   #2, r3
  FFF325B4  754220            mov.l   #20h, r2 ; ' '
  FFF325B7  7F88              sstr.b
  FFF325B9  71860E            add     #0Eh, r8, r6
  FFF325BC  EF61              mov.l   r6, r1
  FFF325BE  6623              mov.l   #2, r3
  FFF325C0  754220            mov.l   #20h, r2 ; ' '
  FFF325C3  7F88              sstr.b
  FFF325C5  71040B            add     #10h+var_5, sp, r4
  FFF325C8  D10B04            mov.w   10h+var_8[sp], [r11]
  FFF325CB  C1070A            mov.b   10h+var_6[sp], [r7]
  FFF325CE  D04A              mov.w   [r4], [r10]
  FFF325D0  C1060D            mov.b   10h+var_3[sp], [r6]
  FFF325D3  D10907            mov.w   10h+var_2[sp], [r9]
  FFF325D6  FB521E340000      mov.l   #byte_341E, r5  ; XREF OUT: 0x0000341E:byte_341E
  FFF325DC  5C51              movu.w  [r5], r1
  FFF325DE  39509E            bsr.w   sub_FFF2C42E  ; XREF OUT: 0xFFF2C42E:sub_FFF2C42E
  FFF325E1  C78103            mov.b   r1, 3[r8]
  FFF325E4  3F6B0A            rtsd    #28h, r6-r11
