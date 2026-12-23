; ============================================================================
; Function: sub_FFF1ADA0
; Address:  0xFFF1ADA0 - 0xFFF1ADCF (size=47 bytes, chunks=1)
; Callers (12):
;   <- 0xFFF16125 (sub_FFF1610E) [Code_Near_Jump]
;   <- 0xFFF16199 (sub_FFF1612A) [Code_Near_Call]
;   <- 0xFFF161EF (sub_FFF161C6) [Code_Near_Call]
;   <- 0xFFF22BD2 (sub_FFF22B9F) [Code_Near_Call]
;   <- 0xFFF2C094 (sub_FFF2C025) [Code_Near_Call]
;   <- 0xFFF37145 (sub_FFF3711F) [Code_Near_Call]
;   <- 0xFFF4CC32 (sub_FFF4CBF0) [Code_Near_Call]
;   <- 0xFFF4D877 (sub_FFF4D838) [Code_Near_Call]
;   <- 0xFFF4DA54 (sub_FFF4DA2B) [Code_Near_Call]
;   <- 0xFFF570EC (sub_FFF57094) [Code_Near_Call]
;   <- 0xFFF57130 (sub_FFF570FC) [Code_Near_Call]
;   <- 0xFFF57190 (sub_FFF57144) [Code_Near_Call]
; ============================================================================

sub_FFF1ADA0:
  ; XREF IN: 0xFFF16125(Code_Near_Jump), 0xFFF16199(Code_Near_Call), 0xFFF161EF(Code_Near_Call), 0xFFF22BD2(Code_Near_Call), 0xFFF2C094(Code_Near_Call), 0xFFF37145(Code_Near_Call), 0xFFF4CC32(Code_Near_Call), 0xFFF4D877(Code_Near_Call), ... (+4)
  FFF1ADA0  7EA6              push.l  r6
  FFF1ADA2  EF46              mov.l   r4, r6
  FFF1ADA4  5F24              movu.w  r2, r4
  FFF1ADA6  5F35              movu.w  r3, r5
  FFF1ADA8  6106              cmp     #0, r6
  FFF1ADAA  2012              beq.b   loc_FFF1ADBC  ; XREF OUT: 0xFFF1ADBC:loc_FFF1ADBC
  FFF1ADAC  6211              add     #1, r1
  FFF1ADAE  5F1F              movu.w  r1, r15
  FFF1ADB0  475F              cmp     r5, r15
  FFF1ADB2  2A06              bgt.b   loc_FFF1ADB8  ; XREF OUT: 0xFFF1ADB8:loc_FFF1ADB8
  FFF1ADB4  474F              cmp     r4, r15
  FFF1ADB6  2814              bge.b   loc_FFF1ADCA  ; XREF OUT: 0xFFF1ADCA:loc_FFF1ADCA
loc_FFF1ADB8:
  ; XREF IN: 0xFFF1ADB2(Code_Near_Jump)
  FFF1ADB8  EF4F              mov.l   r4, r15
  FFF1ADBA  2E10              bra.b   loc_FFF1ADCA  ; XREF OUT: 0xFFF1ADCA:loc_FFF1ADCA
loc_FFF1ADBC:
  ; XREF IN: 0xFFF1ADAA(Code_Near_Jump)
  FFF1ADBC  6011              sub     #1, r1
  FFF1ADBE  5F1F              movu.w  r1, r15
  FFF1ADC0  474F              cmp     r4, r15
  FFF1ADC2  2906              blt.b   loc_FFF1ADC8  ; XREF OUT: 0xFFF1ADC8:loc_FFF1ADC8
  FFF1ADC4  475F              cmp     r5, r15
  FFF1ADC6  2B04              ble.b   loc_FFF1ADCA  ; XREF OUT: 0xFFF1ADCA:loc_FFF1ADCA
loc_FFF1ADC8:
  ; XREF IN: 0xFFF1ADC2(Code_Near_Jump)
  FFF1ADC8  EF5F              mov.l   r5, r15
loc_FFF1ADCA:
  ; XREF IN: 0xFFF1ADB6(Code_Near_Jump), 0xFFF1ADBA(Code_Near_Jump), 0xFFF1ADC6(Code_Near_Jump)
  FFF1ADCA  5FF1              movu.w  r15, r1
  FFF1ADCC  3F6601            rtsd    #4, r6-r6
