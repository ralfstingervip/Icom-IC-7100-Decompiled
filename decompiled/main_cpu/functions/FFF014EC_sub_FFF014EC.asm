; ============================================================================
; Function: sub_FFF014EC
; Address:  0xFFF014EC - 0xFFF0156D (size=129 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF00FA4 (sub_FFF00F78) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF00A10 (sub_FFF00A10) [Code_Near_Call]
;   -> 0xFFF0093C (sub_FFF0093C) [Code_Near_Call]
;   -> 0xFFF01673 (sub_FFF01673) [Code_Near_Call]
;   -> 0xFFF016DC (sub_FFF016DC) [Code_Near_Call]
; ============================================================================

sub_FFF014EC:
  ; XREF IN: 0xFFF00FA4(Code_Near_Call)
  FFF014EC  6E6D              pushm   r6-r13
  FFF014EE  FBD2B8340100      mov.l   #byte_134B8, r13  ; XREF OUT: 0x000134B8:byte_134B8
  FFF014F4  EF17              mov.l   r1, r7
  FFF014F6  EFD1              mov.l   r13, r1
  FFF014F8  0518F5FF          bsr.a   sub_FFF00A10  ; XREF OUT: 0xFFF00A10:sub_FFF00A10
  FFF014FC  FB96FF            mov.l   #-1, r9
  FFF014FF  EF16              mov.l   r1, r6
  FFF01501  7551FF            cmp     #-1, r1
  FFF01504  2064              beq.b   loc_FFF01568  ; XREF OUT: 0xFFF01568:loc_FFF01568
  FFF01506  5B7C              movu.b  r7, r12
  FFF01508  EF67              mov.l   r6, r7
  FFF0150A  7548FF            mov.l   #-1, r8
  FFF0150D  EF1A              mov.l   r1, r10
loc_FFF0150F:
  ; XREF IN: 0xFFF01566(Code_Near_Jump)
  FFF0150F  FBF27C340100      mov.l   #byte_1347C, r15  ; XREF OUT: 0x0001347C:byte_1347C
  FFF01515  FDC275            shll    #2, r7, r5
  FFF01518  4B5F              add     r5, r15
  FFF0151A  ECF4              mov.l   [r15], r4
  FFF0151C  EC45              mov.l   [r4], r5
  FFF0151E  6015              sub     #1, r5
  FFF01520  5B5B              movu.b  r5, r11
  FFF01522  47BC              cmp     r11, r12
  FFF01524  212C              bne.b   loc_FFF01550  ; XREF OUT: 0xFFF01550:loc_FFF01550
  FFF01526  716101            add     #1, r6, r1
  FFF01529  754220            mov.l   #20h, r2 ; ' '
  FFF0152C  5B11              movu.b  r1, r1
  FFF0152E  050EF4FF          bsr.a   sub_FFF0093C  ; XREF OUT: 0xFFF0093C:sub_FFF0093C
  FFF01532  FBF27C340100      mov.l   #byte_1347C, r15  ; XREF OUT: 0x0001347C:byte_1347C
  FFF01538  FDC265            shll    #2, r6, r5
  FFF0153B  4B5F              add     r5, r15
  FFF0153D  ECF5              mov.l   [r15], r5
  FFF0153F  EFD1              mov.l   r13, r1
  FFF01541  F85600            mov.l   #0, [r5]
  FFF01544  EF62              mov.l   r6, r2
  FFF01546  5B83              movu.b  r8, r3
  FFF01548  052B0100          bsr.a   sub_FFF01673  ; XREF OUT: 0xFFF01673:sub_FFF01673
  FFF0154C  6609              mov.l   #0, r9
  FFF0154E  2E12              bra.b   loc_FFF01560  ; XREF OUT: 0xFFF01560:loc_FFF01560
loc_FFF01550:
  ; XREF IN: 0xFFF01524(Code_Near_Jump)
  FFF01550  EFD1              mov.l   r13, r1
  FFF01552  EF62              mov.l   r6, r2
  FFF01554  05880100          bsr.a   sub_FFF016DC  ; XREF OUT: 0xFFF016DC:sub_FFF016DC
  FFF01558  EF68              mov.l   r6, r8
  FFF0155A  EF16              mov.l   r1, r6
  FFF0155C  EF1A              mov.l   r1, r10
  FFF0155E  EF17              mov.l   r1, r7
loc_FFF01560:
  ; XREF IN: 0xFFF0154E(Code_Near_Jump)
  FFF01560  755AFF            cmp     #-1, r10
  FFF01563  15                beq.s   loc_FFF01568  ; XREF OUT: 0xFFF01568:loc_FFF01568
  FFF01564  47BC              cmp     r11, r12
  FFF01566  21A9              bne.b   loc_FFF0150F  ; XREF OUT: 0xFFF0150F:loc_FFF0150F
loc_FFF01568:
  ; XREF IN: 0xFFF01504(Code_Near_Jump), 0xFFF01563(Code_Near_Jump)
  FFF01568  EF91              mov.l   r9, r1
  FFF0156A  3F6D08            rtsd    #20h, r6-r13
