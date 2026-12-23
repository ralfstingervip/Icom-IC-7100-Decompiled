; ============================================================================
; Function: sub_803E6F2
; Address:  0x0803E6F2 - 0x0803E916 (size=548 bytes, chunks=1)
; Callers (1):
;   <- 0x0803F430 (sub_803F40C) [Code_Near_Call]
; Callees (6):
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0803E600 (sub_803E570) [Code_Near_Jump]
; Strings referenced (2):
;   0x0803E920: 'CALLER'
;   0x0803E928: 'CALLED'
; ============================================================================

sub_803E6F2:
  ; XREF IN: 0x0803F430(Code_Near_Call)
  0803E6F2  2DE9F043          PUSH.W  {R4-R9,LR}
  0803E6F6  87B0              SUB     SP, SP, #0x1C
  0803E6F8  8046              MOV     R8, R0
  0803E6FA  8946              MOV     R9, R1
  0803E6FC  1646              MOV     R6, R2
  0803E6FE  1F46              MOV     R7, R3
  0803E700  0E9C              LDR     R4, [SP,#0x38+arg_0]
  0803E702  002C              CMP     R4, #0
  0803E704  00F00681          BEQ.W   loc_803E914  ; XREF OUT: 0x0803E914:loc_803E914
  0803E708  0020              MOVS    R0, #0
  0803E70A  8DF80B00          STRB.W  R0, [SP,#0x38+var_2D]
  0803E70E  8DF81500          STRB.W  R0, [SP,#0x38+var_23]
  0803E712  8DF81600          STRB.W  R0, [SP,#0x38+var_22]
  0803E716  0520              MOVS    R0, #5
  0803E718  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803E71C  1420              MOVS    R0, #0x14
  0803E71E  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803E722  4820              MOVS    R0, #0x48 ; 'H'
  0803E724  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803E728  0320              MOVS    R0, #3
  0803E72A  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  0803E72E  0620              MOVS    R0, #6
  0803E730  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0803E734  0FF2E810          ADR.W   R0, aCaller_0; "CALLER"  ; XREF OUT: 0x0803E920:aCaller_0
  0803E738  0490              STR     R0, [SP,#0x38+var_28]
  0803E73A  0022              MOVS    R2, #0
  0803E73C  03A9              ADD     R1, SP, #0x38+var_2C
  0803E73E  02A8              ADD     R0, SP, #0x38+var_30
  0803E740  FBF748FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803E744  0020              MOVS    R0, #0
  0803E746  0090              STR     R0, [SP,#0x38+var_38]
  0803E748  0023              MOVS    R3, #0
  0803E74A  9DF81420          LDRB.W  R2, [SP,#0x38+var_24]
  0803E74E  0499              LDR     R1, [SP,#0x38+var_28]
  0803E750  9DF80C00          LDRB.W  R0, [SP,#0x38+var_2C]
  0803E754  F1F718FB          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803E758  9DF80810          LDRB.W  R1, [SP,#0x38+var_30]
  0803E75C  4018              ADDS    R0, R0, R1
  0803E75E  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803E762  1420              MOVS    R0, #0x14
  0803E764  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803E768  8DF80C80          STRB.W  R8, [SP,#0x38+var_2C]
  0803E76C  0120              MOVS    R0, #1
  0803E76E  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0803E772  6AA5              ADR     R5, unk_803E91C  ; XREF OUT: 0x0803E91C:unk_803E91C
  0803E774  0495              STR     R5, [SP,#0x38+var_28]
  0803E776  0020              MOVS    R0, #0
  0803E778  0090              STR     R0, [SP,#0x38+var_38]
  0803E77A  0346              MOV     R3, R0
  0803E77C  0122              MOVS    R2, #1
  0803E77E  2946              MOV     R1, R5
  0803E780  4046              MOV     R0, R8
  0803E782  F1F701FB          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803E786  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803E78A  0022              MOVS    R2, #0
  0803E78C  03A9              ADD     R1, SP, #0x38+var_2C
  0803E78E  02A8              ADD     R0, SP, #0x38+var_30
  0803E790  FBF720FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803E794  0F20              MOVS    R0, #0xF
  0803E796  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803E79A  2420              MOVS    R0, #0x24 ; '$'
  0803E79C  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803E7A0  9020              MOVS    R0, #0x90
  0803E7A2  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803E7A6  0320              MOVS    R0, #3
  0803E7A8  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  0803E7AC  0D21              MOVS    R1, #0xD
  0803E7AE  04F11C00          ADD.W   R0, R4, #0x1C
  0803E7B2  F1F7B9FA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803E7B6  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0803E7BA  04F21C00          ADDW    R0, R4, #0x1C
  0803E7BE  0490              STR     R0, [SP,#0x38+var_28]
  0803E7C0  0022              MOVS    R2, #0
  0803E7C2  03A9              ADD     R1, SP, #0x38+var_2C
  0803E7C4  02A8              ADD     R0, SP, #0x38+var_30
  0803E7C6  FBF705FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803E7CA  0F20              MOVS    R0, #0xF
  0803E7CC  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803E7D0  3420              MOVS    R0, #0x34 ; '4'
  0803E7D2  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803E7D6  9020              MOVS    R0, #0x90
  0803E7D8  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803E7DC  8DF80C90          STRB.W  R9, [SP,#0x38+var_2C]
  0803E7E0  1221              MOVS    R1, #0x12
  0803E7E2  04F10A00          ADD.W   R0, R4, #0xA
  0803E7E6  F1F79FFA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803E7EA  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0803E7EE  04F20A00          ADDW    R0, R4, #0xA
  0803E7F2  0490              STR     R0, [SP,#0x38+var_28]
  0803E7F4  0197              STR     R7, [SP,#0x38+var_34]
  0803E7F6  0096              STR     R6, [SP,#0x38+var_38]
  0803E7F8  9DF80A30          LDRB.W  R3, [SP,#0x38+var_2E]
  0803E7FC  03AA              ADD     R2, SP, #0x38+var_2C
  0803E7FE  0021              MOVS    R1, #0
  0803E800  0846              MOV     R0, R1
  0803E802  FFF777FE          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803E806  3878              LDRB    R0, [R7]
  0803E808  0090              STR     R0, [SP,#0x38+var_38]
  0803E80A  3378              LDRB    R3, [R6]
  0803E80C  0022              MOVS    R2, #0
  0803E80E  03A9              ADD     R1, SP, #0x38+var_2C
  0803E810  02A8              ADD     R0, SP, #0x38+var_30
  0803E812  FBF724FF          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0803E816  0520              MOVS    R0, #5
  0803E818  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803E81C  4420              MOVS    R0, #0x44 ; 'D'
  0803E81E  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803E822  4820              MOVS    R0, #0x48 ; 'H'
  0803E824  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803E828  0320              MOVS    R0, #3
  0803E82A  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  0803E82E  0620              MOVS    R0, #6
  0803E830  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0803E834  0FF2F000          ADR.W   R0, aCalled; "CALLED"  ; XREF OUT: 0x0803E928:aCalled
  0803E838  0490              STR     R0, [SP,#0x38+var_28]
  0803E83A  0022              MOVS    R2, #0
  0803E83C  03A9              ADD     R1, SP, #0x38+var_2C
  0803E83E  02A8              ADD     R0, SP, #0x38+var_30
  0803E840  FBF7C8FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803E844  0020              MOVS    R0, #0
  0803E846  0090              STR     R0, [SP,#0x38+var_38]
  0803E848  0346              MOV     R3, R0
  0803E84A  9DF81420          LDRB.W  R2, [SP,#0x38+var_24]
  0803E84E  0499              LDR     R1, [SP,#0x38+var_28]
  0803E850  9DF80C00          LDRB.W  R0, [SP,#0x38+var_2C]
  0803E854  F1F798FA          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803E858  9DF80810          LDRB.W  R1, [SP,#0x38+var_30]
  0803E85C  4018              ADDS    R0, R0, R1
  0803E85E  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803E862  4420              MOVS    R0, #0x44 ; 'D'
  0803E864  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803E868  8DF80C80          STRB.W  R8, [SP,#0x38+var_2C]
  0803E86C  0120              MOVS    R0, #1
  0803E86E  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0803E872  0495              STR     R5, [SP,#0x38+var_28]
  0803E874  0020              MOVS    R0, #0
  0803E876  0090              STR     R0, [SP,#0x38+var_38]
  0803E878  0346              MOV     R3, R0
  0803E87A  0122              MOVS    R2, #1
  0803E87C  2946              MOV     R1, R5
  0803E87E  4046              MOV     R0, R8
  0803E880  F1F782FA          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803E884  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803E888  0022              MOVS    R2, #0
  0803E88A  03A9              ADD     R1, SP, #0x38+var_2C
  0803E88C  02A8              ADD     R0, SP, #0x38+var_30
  0803E88E  FBF7A1FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803E892  0F20              MOVS    R0, #0xF
  0803E894  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803E898  5420              MOVS    R0, #0x54 ; 'T'
  0803E89A  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803E89E  9020              MOVS    R0, #0x90
  0803E8A0  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803E8A4  0320              MOVS    R0, #3
  0803E8A6  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  0803E8AA  0D21              MOVS    R1, #0xD
  0803E8AC  04F13C00          ADD.W   R0, R4, #0x3C ; '<'
  0803E8B0  F1F73AFA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803E8B4  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0803E8B8  04F23C00          ADDW    R0, R4, #0x3C ; '<'
  0803E8BC  0490              STR     R0, [SP,#0x38+var_28]
  0803E8BE  0022              MOVS    R2, #0
  0803E8C0  03A9              ADD     R1, SP, #0x38+var_2C
  0803E8C2  02A8              ADD     R0, SP, #0x38+var_30
  0803E8C4  FBF786FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803E8C8  0F20              MOVS    R0, #0xF
  0803E8CA  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803E8CE  6420              MOVS    R0, #0x64 ; 'd'
  0803E8D0  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803E8D4  9020              MOVS    R0, #0x90
  0803E8D6  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803E8DA  8DF80C90          STRB.W  R9, [SP,#0x38+var_2C]
  0803E8DE  1221              MOVS    R1, #0x12
  0803E8E0  04F12A00          ADD.W   R0, R4, #0x2A ; '*'
  0803E8E4  F1F720FA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803E8E8  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0803E8EC  04F22A00          ADDW    R0, R4, #0x2A ; '*'
  0803E8F0  0490              STR     R0, [SP,#0x38+var_28]
  0803E8F2  0197              STR     R7, [SP,#0x38+var_34]
  0803E8F4  0096              STR     R6, [SP,#0x38+var_38]
  0803E8F6  9DF80A30          LDRB.W  R3, [SP,#0x38+var_2E]
  0803E8FA  03AA              ADD     R2, SP, #0x38+var_2C
  0803E8FC  0021              MOVS    R1, #0
  0803E8FE  0120              MOVS    R0, #1
  0803E900  FFF7F8FD          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803E904  3878              LDRB    R0, [R7]
  0803E906  0090              STR     R0, [SP,#0x38+var_38]
  0803E908  3378              LDRB    R3, [R6]
  0803E90A  0022              MOVS    R2, #0
  0803E90C  03A9              ADD     R1, SP, #0x38+var_2C
  0803E90E  02A8              ADD     R0, SP, #0x38+var_30
  0803E910  FBF7A5FE          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_803E914:
  ; XREF IN: 0x0803E704(Code_Near_Jump)
  0803E914  74E6              B       loc_803E600  ; XREF OUT: 0x0803E600:loc_803E600
