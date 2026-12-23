; ============================================================================
; Function: sub_FFF6B5B4
; Address:  0xFFF6B5B4 - 0xFFF6B617 (size=99 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6B321 (sub_FFF6B22F) [Code_Near_Call]
;   <- 0xFFF6B729 (sub_FFF6B70A) [Code_Near_Call]
;   <- 0xFFF6B74C (sub_FFF6B739) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF6B945 (sub_FFF6B945) [Code_Near_Call]
; ============================================================================

sub_FFF6B5B4:
  ; XREF IN: 0xFFF6B321(Code_Near_Call), 0xFFF6B729(Code_Near_Call), 0xFFF6B74C(Code_Near_Jump)
  FFF6B5B4  6E67              pushm   r6-r7
  FFF6B5B6  EF16              mov.l   r1, r6
  FFF6B5B8  EF27              mov.l   r2, r7
  FFF6B5BA  6101              cmp     #0, r1
  FFF6B5BC  201B              beq.b   loc_FFF6B5D7  ; XREF OUT: 0xFFF6B5D7:loc_FFF6B5D7
  FFF6B5BE  FB12A1220000      mov.l   #byte_22A1, r1  ; XREF OUT: 0x000022A1:byte_22A1
  FFF6B5C4  754315            mov.l   #15h, r3
  FFF6B5C7  6602              mov.l   #0, r2
  FFF6B5C9  7F88              sstr.b
  FFF6B5CB  FB12A1220000      mov.l   #byte_22A1, r1  ; XREF OUT: 0x000022A1:byte_22A1
  FFF6B5D1  EF62              mov.l   r6, r2
  FFF6B5D3  5B73              movu.b  r7, r3
  FFF6B5D5  7F8F              smovf
loc_FFF6B5D7:
  ; XREF IN: 0xFFF6B5BC(Code_Near_Jump)
  FFF6B5D7  6605              mov.l   #0, r5
  FFF6B5D9  7EA5              push.l  r5
  FFF6B5DB  FB42A1220000      mov.l   #byte_22A1, r4  ; XREF OUT: 0x000022A1:byte_22A1
  FFF6B5E1  FB328D220000      mov.l   #byte_228D, r3  ; XREF OUT: 0x0000228D:byte_228D
  FFF6B5E7  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF6B5ED  754232            mov.l   #32h, r2 ; '2'
  FFF6B5F0  395503            bsr.w   sub_FFF6B945  ; XREF OUT: 0xFFF6B945:sub_FFF6B945
  FFF6B5F3  6240              add     #4, sp
  FFF6B5F5  FB1218210000      mov.l   #byte_2118, r1  ; XREF OUT: 0x00002118:byte_2118
  FFF6B5FB  754390            mov.l   #-70h, r3
  FFF6B5FE  6602              mov.l   #0, r2
  FFF6B600  7F88              sstr.b
  FFF6B602  FB4284220000      mov.l   #byte_2284, r4  ; XREF OUT: 0x00002284:byte_2284
  FFF6B608  3E4100            mov.l   #0, 4[r4]
  FFF6B60B  FB4210210000      mov.l   #byte_2110, r4  ; XREF OUT: 0x00002110:byte_2110
  FFF6B611  F846FF            mov.l   #-1, [r4]
  FFF6B614  3F6702            rtsd    #8, r6-r7
