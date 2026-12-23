; ============================================================================
; Function: sub_FFF669EB
; Address:  0xFFF669EB - 0xFFF66A1D (size=50 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF66C0A (sub_FFF66AF0) [Code_Near_Call]
;   <- 0xFFF66C58 (sub_FFF66AF0) [Code_Near_Call]
;   <- 0xFFF66CF8 (sub_FFF66CAF) [Code_Near_Call]
;   <- 0xFFF66D2C (sub_FFF66CAF) [Code_Near_Call]
;   <- 0xFFF66D42 (sub_FFF66CAF) [Code_Near_Call]
;   <- 0xFFF66EC7 (sub_FFF66E20) [Code_Near_Call]
;   <- 0xFFF66FEB (sub_FFF66F6B) [Code_Near_Call]
;   <- 0xFFF67351 (sub_FFF67337) [Code_Near_Call]
;   <- 0xFFF685B5 (sub_FFF68590) [Code_Near_Call]
; ============================================================================

sub_FFF669EB:
  ; XREF IN: 0xFFF66C0A(Code_Near_Call), 0xFFF66C58(Code_Near_Call), 0xFFF66CF8(Code_Near_Call), 0xFFF66D2C(Code_Near_Call), 0xFFF66D42(Code_Near_Call), 0xFFF66EC7(Code_Near_Call), 0xFFF66FEB(Code_Near_Call), 0xFFF67351(Code_Near_Call), ... (+1)
  FFF669EB  7EA6              push.l  r6
  FFF669ED  5B16              movu.b  r1, r6
  FFF669EF  66A1              mov.l   #0Ah, r1
  FFF669F1  660F              mov.l   #0, r15
  FFF669F3  FB22F0200000      mov.l   #byte_20F0, r2  ; XREF OUT: 0x000020F0:byte_20F0
loc_FFF669F9:
  ; XREF IN: 0xFFF66A16(Code_Near_Jump)
  FFF669F9  5825              movu.b  [r2], r5
  FFF669FB  7555FF            cmp     #-1, r5
  FFF669FE  201A              beq.b   loc_FFF66A18  ; XREF OUT: 0xFFF66A18:loc_FFF66A18
  FFF66A00  EF54              mov.l   r5, r4
  FFF66A02  FB32981E0000      mov.l   #byte_1E98, r3  ; XREF OUT: 0x00001E98:byte_1E98
  FFF66A08  75143C            mul     #3Ch, r4 ; '<'
  FFF66A0B  4B43              add     r4, r3
  FFF66A0D  4436              cmp     [r3], r6
  FFF66A0F  1B                bne.s   loc_FFF66A12  ; XREF OUT: 0xFFF66A12:loc_FFF66A12
  FFF66A10  EF3F              mov.l   r3, r15
loc_FFF66A12:
  ; XREF IN: 0xFFF66A0F(Code_Near_Jump)
  FFF66A12  6212              add     #1, r2
  FFF66A14  6011              sub     #1, r1
  FFF66A16  21E3              bne.b   loc_FFF669F9  ; XREF OUT: 0xFFF669F9:loc_FFF669F9
loc_FFF66A18:
  ; XREF IN: 0xFFF669FE(Code_Near_Jump)
  FFF66A18  EFF1              mov.l   r15, r1
  FFF66A1A  3F6601            rtsd    #4, r6-r6
