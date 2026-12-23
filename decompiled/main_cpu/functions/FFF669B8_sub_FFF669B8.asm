; ============================================================================
; Function: sub_FFF669B8
; Address:  0xFFF669B8 - 0xFFF669EB (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF66FC1 (sub_FFF66F6B) [Code_Near_Call]
; ============================================================================

sub_FFF669B8:
  ; XREF IN: 0xFFF66FC1(Code_Near_Call)
  FFF669B8  7EA6              push.l  r6
  FFF669BA  5B16              movu.b  r1, r6
  FFF669BC  66A1              mov.l   #0Ah, r1
  FFF669BE  660F              mov.l   #0, r15
  FFF669C0  FB32F0200000      mov.l   #byte_20F0, r3  ; XREF OUT: 0x000020F0:byte_20F0
loc_FFF669C6:
  ; XREF IN: 0xFFF669E4(Code_Near_Jump)
  FFF669C6  5835              movu.b  [r3], r5
  FFF669C8  7555FF            cmp     #-1, r5
  FFF669CB  201B              beq.b   loc_FFF669E6  ; XREF OUT: 0xFFF669E6:loc_FFF669E6
  FFF669CD  EF54              mov.l   r5, r4
  FFF669CF  FB22981E0000      mov.l   #byte_1E98, r2  ; XREF OUT: 0x00001E98:byte_1E98
  FFF669D5  75143C            mul     #3Ch, r4 ; '<'
  FFF669D8  FEC425            movu.b  [r4, r2], r5
  FFF669DB  4765              cmp     r6, r5
  FFF669DD  1B                bne.s   loc_FFF669E0  ; XREF OUT: 0xFFF669E0:loc_FFF669E0
  FFF669DE  661F              mov.l   #1, r15
loc_FFF669E0:
  ; XREF IN: 0xFFF669DD(Code_Near_Jump)
  FFF669E0  6213              add     #1, r3
  FFF669E2  6011              sub     #1, r1
  FFF669E4  21E2              bne.b   loc_FFF669C6  ; XREF OUT: 0xFFF669C6:loc_FFF669C6
loc_FFF669E6:
  ; XREF IN: 0xFFF669CB(Code_Near_Jump)
  FFF669E6  EFF1              mov.l   r15, r1
  FFF669E8  3F6601            rtsd    #4, r6-r6
