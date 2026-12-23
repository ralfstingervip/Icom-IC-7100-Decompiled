; ============================================================================
; Function: sub_21B63
; Address:  0x00021B63 - 0x00021BC1 (size=94 bytes, chunks=1)
; Callers (2):
;   <- 0x00021D00 (sub_21CA8) [Code_Near_Call]
;   <- 0x00021E9A (sub_21CA8) [Code_Near_Call]
; Callees (2):
;   -> 0x00028327 (sub_28327) [Code_Near_Call]
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
; ============================================================================

sub_21B63:
  ; XREF IN: 0x00021D00(Code_Near_Call), 0x00021E9A(Code_Near_Call)
  00021B63  3876              psh     T3, T2
  00021B65  50D5              pshboth XAR5
  00021B67  4EFE              aadd    #-2, SP
  00021B69  2257              mov     T1, T3
  00021B6B  7C00105A          sub     #10h, AR2, T1
  00021B6F  5390              || mov AR1, hi(AC0)
  00021B71  5C45              sfts    AC0, T1, AC1
  00021B73  7A00010A          mov     #1 << #16, AC0
  00021B77  2410              add     AC1, AC0
  00021B79  4409              mov     hi(AC0), AR1
  00021B7B  76002048          mov     #20h, T0
  00021B7F  234D              || mov T0, AR5
  00021B81  149080            aadd    AR1, AR0
  00021B84  2794              || sub AR1, T0
  00021B86  6C028327          call    sub_28327  ; XREF OUT: 0x00028327:sub_28327
  00021B8A  767FFF48          mov     #7FFFh, T0
  00021B8E  9EB0              xccpart AC0 <= #0
  00021B90  043026            bcc     loc_21BB9, AC0 <= #0  ; XREF OUT: 0x00021BB9:loc_21BB9
  00021B93  100920            mant    AC0, AC0
  00021B96  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  00021B99  2374              || mov T3, T0
  00021B9B  2268              mov     T2, AR0
  00021B9D  4405              mov     hi(AC0), T1
  00021B9F  53D0              || mov AR5, hi(AC0)
  00021BA1  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  00021BA5  A500              mov     IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  00021BA7  3C04              mov     #0, T0
  00021BA9  9EC5              xccpart T1 > #0
  00021BAB  6645              bcc     loc_21BB9, T1 > #0  ; XREF OUT: 0x00021BB9:loc_21BB9
  00021BAD  5240              mov     T0, hi(AC0)
  00021BAF  7A7FFF1A          mov     #7FFFh << #16, AC1
  00021BB3  5D05              || sfts AC0, T1
  00021BB5  2601              sub     AC0, AC1
  00021BB7  4414              mov     hi(AC1), T0
loc_21BB9:
  ; XREF IN: 0x00021B90(Code_Near_Jump), 0x00021BAB(Code_Near_Jump)
  00021BB9  4E02              aadd    #2, SP
  00021BBB  50D4              popboth XAR5
  00021BBD  3A76              pop     T3, T2
  00021BBF  4804              ret
