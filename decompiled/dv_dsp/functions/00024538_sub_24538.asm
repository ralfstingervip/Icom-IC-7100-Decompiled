; ============================================================================
; Function: sub_24538
; Address:  0x00024538 - 0x0002455E (size=38 bytes, chunks=1)
; Callers (13):
;   <- 0x00020129 (sub_20087) [Code_Near_Call]
;   <- 0x00025FED (sub_25F78) [Code_Near_Call]
;   <- 0x0002685C (sub_2682F) [Code_Near_Call]
;   <- 0x00026D5C (sub_26CEB) [Code_Near_Call]
;   <- 0x00026D73 (sub_26CEB) [Code_Near_Call]
;   <- 0x000276F4 (sub_276E2) [Code_Near_Call]
;   <- 0x00027745 (sub_2772B) [Code_Near_Call]
;   <- 0x000278CC (sub_27841) [Code_Near_Call]
;   <- 0x00028903 (sub_287E7) [Code_Near_Call]
;   <- 0x000293AA (sub_293A1) [Code_Near_Call]
;   <- 0x000293DE (sub_293A1) [Code_Near_Call]
;   <- 0x00029795 (sub_29717) [Code_Near_Call]
;   <- 0x00029A9C (sub_29A46) [Code_Near_Call]
; ============================================================================

sub_24538:
  ; XREF IN: 0x00020129(Code_Near_Call), 0x00025FED(Code_Near_Call), 0x0002685C(Code_Near_Call), 0x00026D5C(Code_Near_Call), 0x00026D73(Code_Near_Call), 0x000276F4(Code_Near_Call), 0x00027745(Code_Near_Call), 0x000278CC(Code_Near_Call), ... (+5)
  00024538  4EFF              aadd    #-1, SP
  0002453A  2242              mov     T0, AC2
  0002453C  2201              mov     AC0, AC1
  0002453E  2C21              xor     AC2, AC1
  00024540  3222              abs     AC2
  00024542  3200              abs     AC0
  00024544  C200              mov     AC2, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00024546  130420            || cmp AC0 < AC2, TC1
  00024549  10053F            sfts    AC0, #-1
  0002454C  00740F            rptcc   #0Fh, !TC1
  0002454F  DE0003            subc    IER0, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00024552  3C00              mov     #0, AC0
  00024554  9EE4              xccpart TC1
  00024556  3400              neg     AC0
  00024558  9EA1              xccpart AC1 < #0
  0002455A  4E01              aadd    #1, SP
  0002455C  4804              ret
