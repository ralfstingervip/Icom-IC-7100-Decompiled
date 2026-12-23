; ============================================================================
; Function: sub_FFF47001
; Address:  0xFFF47001 - 0xFFF470A6 (size=165 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF46164 (sub_FFF46159) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF46C1A (sub_FFF46C1A) [Code_Near_Call]
;   -> 0xFFF4B068 (sub_FFF4B068) [Code_Near_Call]
;   -> 0xFFF4B029 (sub_FFF4B029) [Code_Near_Call]
;   -> 0xFFF46DA1 (sub_FFF46DA1) [Code_Near_Call]
; ============================================================================

sub_FFF47001:
  ; XREF IN: 0xFFF46164(Code_Near_Call)
  FFF47001  6E69              pushm   r6-r9
  FFF47003  FB7244DD0000      mov.l   #byte_DD44, r7  ; XREF OUT: 0x0000DD44:byte_DD44
  FFF47009  FB822DDD0000      mov.l   #byte_DD2D, r8  ; XREF OUT: 0x0000DD2D:byte_DD2D
  FFF4700F  FB922CDD0000      mov.l   #byte_DD2C, r9  ; XREF OUT: 0x0000DD2C:byte_DD2C
loc_FFF47015:
  ; XREF IN: 0xFFF47052(Code_Near_Jump), 0xFFF4706B(Code_Near_Jump), 0xFFF47070(Code_Near_Jump), 0xFFF470A0(Code_Near_Jump)
  FFF47015  FBF29AE80000      mov.l   #byte_E89A, r15  ; XREF OUT: 0x0000E89A:byte_E89A
  FFF4701B  59F401            movu.b  1[r15], r4
  FFF4701E  44F4              cmp     [r15], r4
  FFF47020  3A8300            beq.w   loc_FFF470A3  ; XREF OUT: 0xFFF470A3:loc_FFF470A3
  FFF47023  FB52D2E70000      mov.l   #byte_E7D2, r5  ; XREF OUT: 0x0000E7D2:byte_E7D2
  FFF47029  FEC456            movu.b  [r4, r5], r6
  FFF4702C  6214              add     #1, r4
  FFF4702E  C7F401            mov.b   r4, 1[r15]
  FFF47031  5B44              movu.b  r4, r4
  FFF47033  7554C7            cmp     #-39h, r4
  FFF47036  2B06              ble.b   loc_FFF4703C  ; XREF OUT: 0xFFF4703C:loc_FFF4703C
  FFF47038  F9F40100          mov.b   #0, 1[r15]
loc_FFF4703C:
  ; XREF IN: 0xFFF47036(Code_Near_Jump)
  FFF4703C  39DEFB            bsr.w   sub_FFF46C1A  ; XREF OUT: 0xFFF46C1A:sub_FFF46C1A
  FFF4703F  755624            cmp     #24h, r6 ; '$'
  FFF47042  1F                bne.s   loc_FFF47049  ; XREF OUT: 0xFFF47049:loc_FFF47049
  FFF47043  F88400            mov.b   #0, [r8]
  FFF47046  F89405            mov.b   #5, [r9]
loc_FFF47049:
  ; XREF IN: 0xFFF47042(Code_Near_Jump)
  FFF47049  5895              movu.b  [r9], r5
  FFF4704B  6155              cmp     #5, r5
  FFF4704D  17                beq.s   loc_FFF47054  ; XREF OUT: 0xFFF47054:loc_FFF47054
  FFF4704E  6165              cmp     #6, r5
  FFF47050  2022              beq.b   loc_FFF47072  ; XREF OUT: 0xFFF47072:loc_FFF47072
  FFF47052  2EC3              bra.b   loc_FFF47015  ; XREF OUT: 0xFFF47015:loc_FFF47015
loc_FFF47054:
  ; XREF IN: 0xFFF4704D(Code_Near_Jump)
  FFF47054  5885              movu.b  [r8], r5
  FFF47056  FE0576            mov.b   r6, [r5, r7]
  FFF47059  6215              add     #1, r5
  FFF4705B  C385              mov.b   r5, [r8]
  FFF4705D  5B55              movu.b  r5, r5
  FFF4705F  755555            cmp     #55h, r5 ; 'U'
  FFF47062  2B07              ble.b   loc_FFF47069  ; XREF OUT: 0xFFF47069:loc_FFF47069
  FFF47064  F88400            mov.b   #0, [r8]
  FFF47067  2E36              bra.b   loc_FFF4709D  ; XREF OUT: 0xFFF4709D:loc_FFF4709D
loc_FFF47069:
  ; XREF IN: 0xFFF47062(Code_Near_Jump)
  FFF47069  61D6              cmp     #0Dh, r6
  FFF4706B  21AA              bne.b   loc_FFF47015  ; XREF OUT: 0xFFF47015:loc_FFF47015
  FFF4706D  F89406            mov.b   #6, [r9]
  FFF47070  2EA5              bra.b   loc_FFF47015  ; XREF OUT: 0xFFF47015:loc_FFF47015
loc_FFF47072:
  ; XREF IN: 0xFFF47050(Code_Near_Jump)
  FFF47072  61A6              cmp     #0Ah, r6
  FFF47074  2129              bne.b   loc_FFF4709D  ; XREF OUT: 0xFFF4709D:loc_FFF4709D
  FFF47076  5885              movu.b  [r8], r5
  FFF47078  EF71              mov.l   r7, r1
  FFF4707A  FE0576            mov.b   r6, [r5, r7]
  FFF4707D  6215              add     #1, r5
  FFF4707F  C385              mov.b   r5, [r8]
  FFF47081  39E73F            bsr.w   sub_FFF4B068  ; XREF OUT: 0xFFF4B068:sub_FFF4B068
  FFF47084  6101              cmp     #0, r1
  FFF47086  2014              beq.b   loc_FFF4709A  ; XREF OUT: 0xFFF4709A:loc_FFF4709A
  FFF47088  FBE22BDD0000      mov.l   #byte_DD2B, r14  ; XREF OUT: 0x0000DD2B:byte_DD2B
  FFF4708E  58E5              movu.b  [r14], r5
  FFF47090  6105              cmp     #0, r5
  FFF47092  18                bne.s   loc_FFF4709A  ; XREF OUT: 0xFFF4709A:loc_FFF4709A
  FFF47093  5882              movu.b  [r8], r2
  FFF47095  EF71              mov.l   r7, r1
  FFF47097  39923F            bsr.w   sub_FFF4B029  ; XREF OUT: 0xFFF4B029:sub_FFF4B029
loc_FFF4709A:
  ; XREF IN: 0xFFF47086(Code_Near_Jump), 0xFFF47092(Code_Near_Jump)
  FFF4709A  3907FD            bsr.w   sub_FFF46DA1  ; XREF OUT: 0xFFF46DA1:sub_FFF46DA1
loc_FFF4709D:
  ; XREF IN: 0xFFF47067(Code_Near_Jump), 0xFFF47074(Code_Near_Jump)
  FFF4709D  F89400            mov.b   #0, [r9]
  FFF470A0  3875FF            bra.w   loc_FFF47015  ; XREF OUT: 0xFFF47015:loc_FFF47015
loc_FFF470A3:
  ; XREF IN: 0xFFF47020(Code_Near_Jump)
  FFF470A3  3F6904            rtsd    #10h, r6-r9
