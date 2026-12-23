; ============================================================================
; Function: sub_FFF77630
; Address:  0xFFF77630 - 0xFFF77686 (size=86 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF794B1 (sub_FFF7949F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF773E7 (sub_FFF773E7) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
; ============================================================================

sub_FFF77630:
  ; XREF IN: 0xFFF794B1(Code_Near_Call)
  FFF77630  6E67              pushm   r6-r7
  FFF77632  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF77638  EC45              mov.l   [r4], r5
  FFF7763A  6607              mov.l   #0, r7
  FFF7763C  A95E              mov.l   14h[r5], r6
  FFF7763E  2E3F              bra.b   loc_FFF7767D  ; XREF OUT: 0xFFF7767D:loc_FFF7767D
loc_FFF77640:
  ; XREF IN: 0xFFF7767F(Code_Near_Jump)
  FFF77640  A8ED              mov.l   0Ch[r6], r5
  FFF77642  6105              cmp     #0, r5
  FFF77644  2937              blt.b   loc_FFF7767B  ; XREF OUT: 0xFFF7767B:loc_FFF7767B
  FFF77646  AB6C              mov.l   34h[r6], r4
  FFF77648  B8C5              movu.w  4[r4], r5
  FFF7764A  7C05              btst    #0, r5
  FFF7764C  212F              bne.b   loc_FFF7767B  ; XREF OUT: 0xFFF7767B:loc_FFF7767B
  FFF7764E  B86D              movu.w  2[r6], r5
  FFF77650  FD74C50E          tst     #0Eh, r5
  FFF77654  2027              beq.b   loc_FFF7767B  ; XREF OUT: 0xFFF7767B:loc_FFF7767B
  FFF77656  EF61              mov.l   r6, r1
  FFF77658  398FFD            bsr.w   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF7765B  B86D              movu.w  2[r6], r5
  FFF7765D  FD74C50E          tst     #0Eh, r5
  FFF77661  2015              beq.b   loc_FFF77676  ; XREF OUT: 0xFFF77676:loc_FFF77676
  FFF77663  AB6D              mov.l   34h[r6], r5
  FFF77665  6603              mov.l   #0, r3
  FFF77667  A954              mov.l   10h[r5], r4
  FFF77669  6622              mov.l   #2, r2
  FFF7766B  A945              mov.l   10h[r4], r5
  FFF7766D  EF61              mov.l   r6, r1
  FFF7766F  7F15              jsr     r5
  FFF77671  6107              cmp     #0, r7
  FFF77673  1B                bne.s   loc_FFF77676  ; XREF OUT: 0xFFF77676:loc_FFF77676
  FFF77674  EF17              mov.l   r1, r7
loc_FFF77676:
  ; XREF IN: 0xFFF77661(Code_Near_Jump), 0xFFF77673(Code_Near_Jump)
  FFF77676  EF61              mov.l   r6, r1
  FFF77678  39A3FD            bsr.w   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
loc_FFF7767B:
  ; XREF IN: 0xFFF77644(Code_Near_Jump), 0xFFF7764C(Code_Near_Jump), 0xFFF77654(Code_Near_Jump)
  FFF7767B  ABEE              mov.l   3Ch[r6], r6
loc_FFF7767D:
  ; XREF IN: 0xFFF7763E(Code_Near_Jump)
  FFF7767D  6106              cmp     #0, r6
  FFF7767F  21C1              bne.b   loc_FFF77640  ; XREF OUT: 0xFFF77640:loc_FFF77640
  FFF77681  EF71              mov.l   r7, r1
  FFF77683  3F6702            rtsd    #8, r6-r7
