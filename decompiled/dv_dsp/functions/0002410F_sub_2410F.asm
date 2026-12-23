; ============================================================================
; Function: sub_2410F
; Address:  0x0002410F - 0x00024126 (size=23 bytes, chunks=1)
; Callers (8):
;   <- 0x00020D62 (sub_20D15) [Code_Near_Call]
;   <- 0x00021081 (sub_2106A) [Code_Near_Call]
;   <- 0x000273B7 (sub_2739A) [Code_Near_Call]
;   <- 0x00027BD9 (sub_27B5D) [Code_Near_Call]
;   <- 0x000280A5 (sub_27F89) [Code_Near_Call]
;   <- 0x0002974C (sub_29717) [Code_Near_Call]
;   <- 0x0002AE74 (sub_2AE60) [Code_Near_Call]
;   <- 0x0002B39B (sub_2B371) [Code_Near_Call]
; Callees (1):
;   -> 0x000240D0 (sub_240D0) [Code_Near_Call]
; ============================================================================

sub_2410F:
  ; XREF IN: 0x00020D62(Code_Near_Call), 0x00021081(Code_Near_Call), 0x000273B7(Code_Near_Call), 0x00027BD9(Code_Near_Call), 0x000280A5(Code_Near_Call), 0x0002974C(Code_Near_Call), 0x0002AE74(Code_Near_Call), 0x0002B39B(Code_Near_Call)
  0002410F  4EFF              aadd    #-1, SP
  00024111  08FFBC            call    sub_240D0  ; XREF OUT: 0x000240D0:sub_240D0
  00024114  3CF5              mov     #0Fh, T1
  00024116  2685              sub     AR0, T1
  00024118  4693              bset    SATD
  0002411A  5C05              sfts    AC0, T1
  0002411C  540B              round   AC0
  0002411E  4692              bclr    SATD
  00024120  4404              mov     hi(AC0), T0
  00024122  4E01              aadd    #1, SP
  00024124  4804              ret
