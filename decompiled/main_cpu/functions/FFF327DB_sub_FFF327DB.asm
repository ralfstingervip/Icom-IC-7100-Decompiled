; ============================================================================
; Function: sub_FFF327DB
; Address:  0xFFF327DB - 0xFFF3285B (size=128 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2F4BA (sub_FFF2F3DC) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3278B (sub_FFF3278B) [Code_Near_Call]
;   -> 0xFFF2BE7B (sub_FFF2BE7B) [Code_Near_Call]
; ============================================================================

sub_FFF327DB:
  ; XREF IN: 0xFFF2F4BA(Code_Near_Call)
  FFF327DB  6E6A              pushm   r6-r10
  FFF327DD  EF3A              mov.l   r3, r10
  FFF327DF  5B23              movu.b  r2, r3
  FFF327E1  754220            mov.l   #20h, r2 ; ' '
  FFF327E4  EF19              mov.l   r1, r9
  FFF327E6  6606              mov.l   #0, r6
  FFF327E8  7F88              sstr.b
  FFF327EA  FB22DAC20000      mov.l   #byte_C2DA, r2  ; XREF OUT: 0x0000C2DA:byte_C2DA
  FFF327F0  F8A401            mov.b   #1, [r10]
  FFF327F3  EF24              mov.l   r2, r4
  FFF327F5  6673              mov.l   #7, r3
loc_FFF327F7:
  ; XREF IN: 0xFFF32802(Code_Near_Jump)
  FFF327F7  5845              movu.b  [r4], r5
  FFF327F9  6105              cmp     #0, r5
  FFF327FB  13                beq.s   loc_FFF327FE  ; XREF OUT: 0xFFF327FE:loc_FFF327FE
  FFF327FC  6216              add     #1, r6
loc_FFF327FE:
  ; XREF IN: 0xFFF327FB(Code_Near_Jump)
  FFF327FE  6214              add     #1, r4
  FFF32800  6013              sub     #1, r3
  FFF32802  21F5              bne.b   loc_FFF327F7  ; XREF OUT: 0xFFF327F7:loc_FFF327F7
  FFF32804  5B66              movu.b  r6, r6
  FFF32806  6106              cmp     #0, r6
  FFF32808  2016              beq.b   loc_FFF3281E  ; XREF OUT: 0xFFF3281E:loc_FFF3281E
  FFF3280A  6176              cmp     #7, r6
  FFF3280C  2012              beq.b   loc_FFF3281E  ; XREF OUT: 0xFFF3281E:loc_FFF3281E
  FFF3280E  FB32E05AF8FF      mov.l   #unk_FFF85AE0, r3  ; XREF OUT: 0xFFF85AE0:unk_FFF85AE0
  FFF32814  6674              mov.l   #7, r4
  FFF32816  EF91              mov.l   r9, r1
  FFF32818  3973FF            bsr.w   sub_FFF3278B  ; XREF OUT: 0xFFF3278B:sub_FFF3278B
  FFF3281B  3F6A05            rtsd    #14h, r6-r10
loc_FFF3281E:
  ; XREF IN: 0xFFF32808(Code_Near_Jump), 0xFFF3280C(Code_Near_Jump)
  FFF3281E  6106              cmp     #0, r6
  FFF32820  1C                bne.s   loc_FFF32824  ; XREF OUT: 0xFFF32824:loc_FFF32824
  FFF32821  6606              mov.l   #0, r6
  FFF32823  0B                bra.s   loc_FFF32826  ; XREF OUT: 0xFFF32826:loc_FFF32826
loc_FFF32824:
  ; XREF IN: 0xFFF32820(Code_Near_Jump)
  FFF32824  6616              mov.l   #1, r6
loc_FFF32826:
  ; XREF IN: 0xFFF32823(Code_Near_Jump)
  FFF32826  395596            bsr.w   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF32829  6C16              shll    #1, r6
  FFF3282B  4B16              add     r1, r6
  FFF3282D  FB72BC5DF8FF      mov.l   #byte_FFF85DBC, r7; BE32 data -> 0xFFF9ECA5  ; XREF OUT: 0xFFF85DBC:byte_FFF85DBC
  FFF32833  6C26              shll    #2, r6
  FFF32835  4B67              add     r6, r7
  FFF32837  EF18              mov.l   r1, r8
  FFF32839  EC71              mov.l   [r7], r1
  FFF3283B  6602              mov.l   #0, r2
  FFF3283D  FB36FF            mov.l   #-1, r3
  FFF32840  7F80              suntil.b
  FFF32842  FB46FE            mov.l   #-2, r4
  FFF32845  4334              sub     r3, r4
  FFF32847  EC72              mov.l   [r7], r2
  FFF32849  5B43              movu.b  r4, r3
  FFF3284B  EF91              mov.l   r9, r1
  FFF3284D  7F8F              smovf
  FFF3284F  6118              cmp     #1, r8
  FFF32851  1F                bne.s   loc_FFF32858  ; XREF OUT: 0xFFF32858:loc_FFF32858
  FFF32852  F8A400            mov.b   #0, [r10]
  FFF32855  3F6A05            rtsd    #14h, r6-r10
loc_FFF32858:
  ; XREF IN: 0xFFF32851(Code_Near_Jump)
  FFF32858  3F6A05            rtsd    #14h, r6-r10
