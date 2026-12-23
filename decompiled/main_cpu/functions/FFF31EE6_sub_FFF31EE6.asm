; ============================================================================
; Function: sub_FFF31EE6
; Address:  0xFFF31EE6 - 0xFFF31F25 (size=63 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2F450 (sub_FFF2F3DC) [Code_Near_Call]
;   <- 0xFFF31B72 (sub_FFF31B1B) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EB1E: '1:1:'
; ============================================================================

sub_FFF31EE6:
  ; XREF IN: 0xFFF2F450(Code_Near_Call), 0xFFF31B72(Code_Near_Call)
  FFF31EE6  6E67              pushm   r6-r7
  FFF31EE8  6040              sub     #4, sp
  FFF31EEA  EF37              mov.l   r3, r7
  FFF31EEC  5B23              movu.b  r2, r3
  FFF31EEE  754220            mov.l   #20h, r2 ; ' '
  FFF31EF1  EF16              mov.l   r1, r6
  FFF31EF3  7F88              sstr.b
  FFF31EF5  FB221EEBF9FF      mov.l   #a11_0, r2; "1:1:"  ; XREF OUT: 0xFFF9EB1E:a11_0
  FFF31EFB  EF61              mov.l   r6, r1
  FFF31EFD  050A8CFE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF31F01  EC75              mov.l   [r7], r5
  FFF31F03  5851              movu.b  [r5], r1
  FFF31F05  05C48AFE          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF31F09  C301              mov.b   r1, 4+var_4[sp]
  FFF31F0B  6040              sub     #4, sp
  FFF31F0D  6614              mov.l   #1, r4
  FFF31F0F  3C0206            mov.b   #6, 8+var_6[sp]
  FFF31F12  F8090101          mov.w   #101h, 8+var_8[sp]
  FFF31F16  716204            add     #4, r6, r2
  FFF31F19  710104            add     #8+var_4, sp, r1
  FFF31F1C  EF43              mov.l   r4, r3
  FFF31F1E  052631FF          bsr.a   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF31F22  3F6704            rtsd    #10h, r6-r7
