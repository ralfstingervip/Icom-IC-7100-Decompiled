; ============================================================================
; Function: sub_2821D
; Address:  0x0002821D - 0x0002824A (size=45 bytes, chunks=1)
; Callers (3):
;   <- 0x00026158 (sub_2613C) [Code_Near_Call]
;   <- 0x00027E8D (sub_27D85) [Code_Near_Call]
;   <- 0x0002A282 (sub_2A24D) [Code_Near_Call]
; Callees (2):
;   -> 0x000281D3 (sub_281D3) [Code_Near_Call]
;   -> 0x000281F5 (sub_281F5) [Code_Near_Call]
; ============================================================================

sub_2821D:
  ; XREF IN: 0x00026158(Code_Near_Call), 0x00027E8D(Code_Near_Call), 0x0002A282(Code_Near_Call)
  0002821D  3876              psh     T3, T2
  0002821F  4EFD              aadd    #-3, SP
  00028221  908C              mov     XAR0, XAR4
  00028223  909B              mov     XAR1, XAR3
  00028225  EB00A5            mov     XAR2, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00028228  90B8              mov     XAR3, XAR0
  0002822A  08FFA4            call    sub_281D3  ; XREF OUT: 0x000281D3:sub_281D3
  0002822D  2347              || mov T0, T3
  0002822F  2246              mov     T0, T2
  00028231  90B9              mov     XAR3, XAR1
  00028233  90C8              mov     XAR4, XAR0
  00028235  2274              mov     T3, T0
  00028237  08FFB9            call    sub_281F5  ; XREF OUT: 0x000281F5:sub_281F5
  0002823A  3565              || neg T2, T1
  0002823C  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  0002823F  D66196            add     *AR3, T2, AR1
  00028242  C961              mov     AR1, *AR3
  00028244  4E03              aadd    #3, SP
  00028246  3A76              pop     T3, T2
  00028248  4804              ret
