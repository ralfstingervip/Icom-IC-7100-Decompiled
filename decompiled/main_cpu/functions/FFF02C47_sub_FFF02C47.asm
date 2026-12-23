; ============================================================================
; Function: sub_FFF02C47
; Address:  0xFFF02C47 - 0xFFF02CF0 (size=169 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF39338 (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF39373 (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF3943A (sub_FFF39438) [Code_Near_Call]
;   <- 0xFFF39469 (sub_FFF39460) [Code_Near_Call]
;   <- 0xFFF39486 (sub_FFF3947F) [Code_Near_Call]
;   <- 0xFFF3949E (sub_FFF3949C) [Code_Near_Call]
;   <- 0xFFF394C8 (sub_FFF394BC) [Code_Near_Call]
;   <- 0xFFF394EA (sub_FFF394DF) [Code_Near_Call]
;   <- 0xFFF39501 (sub_FFF39501) [Code_Near_Call]
;   <- 0xFFF39541 (sub_FFF3953F) [Code_Near_Call]
;   <- 0xFFF39653 (sub_FFF39626) [Code_Near_Call]
; ============================================================================

sub_FFF02C47:
  ; XREF IN: 0xFFF39338(Code_Near_Call), 0xFFF39373(Code_Near_Call), 0xFFF3943A(Code_Near_Call), 0xFFF39469(Code_Near_Call), 0xFFF39486(Code_Near_Call), 0xFFF3949E(Code_Near_Call), 0xFFF394C8(Code_Near_Call), 0xFFF394EA(Code_Near_Call), ... (+3)
  FFF02C47  6E25              pushm   r2-r5
  FFF02C49  7FB8              clrpsw  i
loc_FFF02C4B:
  ; XREF IN: 0xFFF02C50(Code_Near_Jump)
  FFF02C4B  FD6A04            mvfc    psw, r4
  FFF02C4E  7D04              btst    #10h, r4
  FFF02C50  21FB              bne.b   loc_FFF02C4B  ; XREF OUT: 0xFFF02C4B:loc_FFF02C4B
  FFF02C52  FB4E26C008        mov.l   #byte_8C026, r4  ; XREF OUT: 0x0008C026:byte_8C026
  FFF02C57  5845              movu.b  [r4], r5
  FFF02C59  FB2E06C008        mov.l   #byte_8C006, r2  ; XREF OUT: 0x0008C006:byte_8C006
  FFF02C5E  5823              movu.b  [r2], r3
  FFF02C60  03                nop
  FFF02C61  03                nop
  FFF02C62  03                nop
  FFF02C63  03                nop
  FFF02C64  03                nop
  FFF02C65  03                nop
  FFF02C66  03                nop
  FFF02C67  03                nop
  FFF02C68  03                nop
  FFF02C69  03                nop
  FFF02C6A  03                nop
  FFF02C6B  03                nop
  FFF02C6C  03                nop
  FFF02C6D  03                nop
  FFF02C6E  03                nop
  FFF02C6F  03                nop
  FFF02C70  03                nop
  FFF02C71  03                nop
  FFF02C72  03                nop
  FFF02C73  03                nop
  FFF02C74  03                nop
  FFF02C75  03                nop
  FFF02C76  03                nop
  FFF02C77  03                nop
  FFF02C78  03                nop
  FFF02C79  03                nop
  FFF02C7A  03                nop
  FFF02C7B  03                nop
  FFF02C7C  03                nop
  FFF02C7D  03                nop
  FFF02C7E  03                nop
  FFF02C7F  03                nop
  FFF02C80  03                nop
  FFF02C81  03                nop
  FFF02C82  03                nop
  FFF02C83  03                nop
  FFF02C84  03                nop
  FFF02C85  03                nop
  FFF02C86  03                nop
  FFF02C87  03                nop
  FFF02C88  03                nop
  FFF02C89  03                nop
  FFF02C8A  03                nop
  FFF02C8B  03                nop
  FFF02C8C  03                nop
  FFF02C8D  03                nop
  FFF02C8E  03                nop
  FFF02C8F  03                nop
  FFF02C90  03                nop
  FFF02C91  03                nop
  FFF02C92  03                nop
  FFF02C93  03                nop
  FFF02C94  03                nop
  FFF02C95  03                nop
  FFF02C96  03                nop
  FFF02C97  03                nop
  FFF02C98  03                nop
  FFF02C99  03                nop
  FFF02C9A  03                nop
  FFF02C9B  7835              bset    #3, r5
  FFF02C9D  C345              mov.b   r5, [r4]
  FFF02C9F  03                nop
  FFF02CA0  03                nop
  FFF02CA1  03                nop
  FFF02CA2  03                nop
  FFF02CA3  03                nop
  FFF02CA4  03                nop
  FFF02CA5  03                nop
  FFF02CA6  03                nop
  FFF02CA7  03                nop
  FFF02CA8  03                nop
  FFF02CA9  03                nop
  FFF02CAA  03                nop
  FFF02CAB  03                nop
  FFF02CAC  03                nop
  FFF02CAD  03                nop
  FFF02CAE  03                nop
  FFF02CAF  03                nop
  FFF02CB0  03                nop
  FFF02CB1  03                nop
  FFF02CB2  03                nop
  FFF02CB3  03                nop
  FFF02CB4  03                nop
  FFF02CB5  03                nop
  FFF02CB6  03                nop
  FFF02CB7  03                nop
  FFF02CB8  03                nop
  FFF02CB9  03                nop
  FFF02CBA  03                nop
  FFF02CBB  03                nop
  FFF02CBC  03                nop
  FFF02CBD  03                nop
  FFF02CBE  7A45              bclr    #4, r5
  FFF02CC0  C345              mov.b   r5, [r4]
  FFF02CC2  7843              bset    #4, r3
  FFF02CC4  C323              mov.b   r3, [r2]
  FFF02CC6  03                nop
  FFF02CC7  03                nop
  FFF02CC8  03                nop
  FFF02CC9  03                nop
  FFF02CCA  03                nop
  FFF02CCB  03                nop
  FFF02CCC  03                nop
  FFF02CCD  03                nop
  FFF02CCE  03                nop
  FFF02CCF  03                nop
  FFF02CD0  03                nop
  FFF02CD1  03                nop
  FFF02CD2  03                nop
  FFF02CD3  03                nop
  FFF02CD4  03                nop
  FFF02CD5  03                nop
  FFF02CD6  03                nop
  FFF02CD7  03                nop
  FFF02CD8  03                nop
  FFF02CD9  03                nop
  FFF02CDA  03                nop
  FFF02CDB  03                nop
  FFF02CDC  03                nop
  FFF02CDD  03                nop
  FFF02CDE  03                nop
  FFF02CDF  03                nop
  FFF02CE0  03                nop
  FFF02CE1  03                nop
  FFF02CE2  03                nop
  FFF02CE3  03                nop
  FFF02CE4  03                nop
  FFF02CE5  03                nop
  FFF02CE6  03                nop
  FFF02CE7  7A35              bclr    #3, r5
  FFF02CE9  C345              mov.b   r5, [r4]
  FFF02CEB  7FA8              setpsw  i
  FFF02CED  6F25              popm    r2-r5
  FFF02CEF  02                rts
