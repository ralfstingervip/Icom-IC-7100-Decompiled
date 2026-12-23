; ============================================================================
; Function: sub_FFF704D3
; Address:  0xFFF704D3 - 0xFFF7057E (size=171 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF70424 (sub_FFF703EC) [Code_Near_Call]
;   <- 0xFFF70455 (sub_FFF703EC) [Code_Near_Call]
;   <- 0xFFF704C1 (sub_FFF703EC) [Code_Near_Call]
;   <- 0xFFF70F48 (sub_FFF70EF6) [Code_Near_Call]
;   <- 0xFFF7124D (sub_FFF71245) [Code_Near_Call]
;   <- 0xFFF71497 (sub_FFF71491) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF70372 (sub_FFF70372) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF704D3:
  ; XREF IN: 0xFFF70424(Code_Near_Call), 0xFFF70455(Code_Near_Call), 0xFFF704C1(Code_Near_Call), 0xFFF70F48(Code_Near_Call), 0xFFF7124D(Code_Near_Call), 0xFFF71497(Code_Near_Call)
  FFF704D3  6E6A              pushm   r6-r10
  FFF704D5  FBA2B02B0100      mov.l   #byte_12BB0, r10  ; XREF OUT: 0x00012BB0:byte_12BB0
  FFF704DB  EF19              mov.l   r1, r9
  FFF704DD  FB8E007008        mov.l   #ICU_IR_BASE, r8  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF704E2  F8A401            mov.b   #1, [r10]
  FFF704E5  FB6E408208        mov.l   #SCI0_BASE, r6  ; XREF OUT: 0x00088240:SCI0_BASE
  FFF704EA  3C62A0            mov.b   #-60h, 2[r6]
  FFF704ED  F56504            btst    #5, 4[r6].b
  FFF704F0  11                beq.s   loc_FFF704F9  ; XREF OUT: 0xFFF704F9:loc_FFF704F9
  FFF704F1  F16D04            bclr    #5, 4[r6].b
loc_FFF704F4:
  ; XREF IN: 0xFFF704F7(Code_Near_Jump)
  FFF704F4  F56504            btst    #5, 4[r6].b
  FFF704F7  21FD              bne.b   loc_FFF704F4  ; XREF OUT: 0xFFF704F4:loc_FFF704F4
loc_FFF704F9:
  ; XREF IN: 0xFFF704F0(Code_Near_Jump)
  FFF704F9  F56404            btst    #4, 4[r6].b
  FFF704FC  11                beq.s   loc_FFF70505  ; XREF OUT: 0xFFF70505:loc_FFF70505
  FFF704FD  F16C04            bclr    #4, 4[r6].b
loc_FFF70500:
  ; XREF IN: 0xFFF70503(Code_Near_Jump)
  FFF70500  F56404            btst    #4, 4[r6].b
  FFF70503  21FD              bne.b   loc_FFF70500  ; XREF OUT: 0xFFF70500:loc_FFF70500
loc_FFF70505:
  ; XREF IN: 0xFFF704FC(Code_Near_Jump)
  FFF70505  F56304            btst    #3, 4[r6].b
  FFF70508  11                beq.s   loc_FFF70511  ; XREF OUT: 0xFFF70511:loc_FFF70511
  FFF70509  F16B04            bclr    #3, 4[r6].b
loc_FFF7050C:
  ; XREF IN: 0xFFF7050F(Code_Near_Jump)
  FFF7050C  F56304            btst    #3, 4[r6].b
  FFF7050F  21FD              bne.b   loc_FFF7050C  ; XREF OUT: 0xFFF7050C:loc_FFF7050C
loc_FFF70511:
  ; XREF IN: 0xFFF70508(Code_Near_Jump)
  FFF70511  FB7E50C300        mov.l   #byte_C350, r7  ; XREF OUT: 0x0000C350:byte_C350
loc_FFF70516:
  ; XREF IN: 0xFFF70537(Code_Near_Jump), 0xFFF70545(Code_Near_Jump)
  FFF70516  F580D8            btst    #0, 0D8h[r8].b
  FFF70519  FCDB52            scgeu.l r5
  FFF7051C  211D              bne.b   loc_FFF70539  ; XREF OUT: 0xFFF70539:loc_FFF70539
  FFF7051E  6017              sub     #1, r7
  FFF70520  5F77              movu.w  r7, r7
  FFF70522  6107              cmp     #0, r7
  FFF70524  210D              bne.b   loc_FFF70531  ; XREF OUT: 0xFFF70531:loc_FFF70531
  FFF70526  3C6200            mov.b   #0, 2[r6]
  FFF70529  FB1200C161C0      mov.l   #-3F9E3F00h, r1
  FFF7052F  2E42              bra.b   loc_FFF70571  ; XREF OUT: 0xFFF70571:loc_FFF70571
loc_FFF70531:
  ; XREF IN: 0xFFF70524(Code_Near_Jump)
  FFF70531  6631              mov.l   #3, r1
  FFF70533  053FFEFF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
  FFF70537  2EDF              bra.b   loc_FFF70516  ; XREF OUT: 0xFFF70516:loc_FFF70516
loc_FFF70539:
  ; XREF IN: 0xFFF7051C(Code_Near_Jump)
  FFF70539  6019              sub     #1, r9
  FFF7053B  5F99              movu.w  r9, r9
  FFF7053D  F188D8            bclr    #0, 0D8h[r8].b
  FFF70540  3C63FF            mov.b   #-1, 3[r6]
  FFF70543  6109              cmp     #0, r9
  FFF70545  21D1              bne.b   loc_FFF70516  ; XREF OUT: 0xFFF70516:loc_FFF70516
  FFF70547  2E1B              bra.b   loc_FFF70562  ; XREF OUT: 0xFFF70562:loc_FFF70562
loc_FFF70549:
  ; XREF IN: 0xFFF70565(Code_Near_Jump)
  FFF70549  6017              sub     #1, r7
  FFF7054B  5F77              movu.w  r7, r7
  FFF7054D  6107              cmp     #0, r7
  FFF7054F  210D              bne.b   loc_FFF7055C  ; XREF OUT: 0xFFF7055C:loc_FFF7055C
  FFF70551  3C6200            mov.b   #0, 2[r6]
  FFF70554  FB1200D661C0      mov.l   #-3F9E2A00h, r1
  FFF7055A  2E17              bra.b   loc_FFF70571  ; XREF OUT: 0xFFF70571:loc_FFF70571
loc_FFF7055C:
  ; XREF IN: 0xFFF7054F(Code_Near_Jump)
  FFF7055C  6631              mov.l   #3, r1
  FFF7055E  0514FEFF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
loc_FFF70562:
  ; XREF IN: 0xFFF70547(Code_Near_Jump)
  FFF70562  F56204            btst    #2, 4[r6].b
  FFF70565  20E4              beq.b   loc_FFF70549  ; XREF OUT: 0xFFF70549:loc_FFF70549
  FFF70567  6601              mov.l   #0, r1
  FFF70569  3C6200            mov.b   #0, 2[r6]
  FFF7056C  C3A1              mov.b   r1, [r10]
  FFF7056E  3F6A05            rtsd    #14h, r6-r10
loc_FFF70571:
  ; XREF IN: 0xFFF7052F(Code_Near_Jump), 0xFFF7055A(Code_Near_Jump)
  FFF70571  05D4FCFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF70575  F8A400            mov.b   #0, [r10]
  FFF70578  FB16FE            mov.l   #-2, r1
  FFF7057B  3F6A05            rtsd    #14h, r6-r10
